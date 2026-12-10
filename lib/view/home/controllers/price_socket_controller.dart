import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/websocket_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/enums/socket_status.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/websocket_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/price_update_model.dart';
import 'package:get/get.dart';

class PriceSocketController extends GetxController {
  PriceSocketController({required this.webSocketService});

  final WebSocketService webSocketService;

  final status = SocketStatus.disconnected.obs;
  final prices = <String, PriceUpdateModel>{}.obs;
  final lastUpdate = Rxn<DateTime>();
  final autoReconnect = true.obs;

  final Set<String> _productIds = <String>{};
  StreamSubscription<dynamic>? _subscription;
  Timer? _reconnectTimer;
  Timer? _silenceTimer;
  int _attempts = 0;

  /// Increments on every connect/disconnect so late callbacks are ignored.
  int _session = 0;

  bool get isActive => status.value != SocketStatus.disconnected;

  @override
  void onInit() {
    super.onInit();
    debugPrint('PriceSocketController onInit $hashCode');
    connect();
  }

  @override
  void onClose() {
    _tearDown();
    super.onClose();
  }

  Future<void> connect() async {
    debugPrint('connect() called ${DateTime.now()} hash:$hashCode');
    _tearDown();
    final session = _session;
    status.value = SocketStatus.connecting;

    try {
      final stream = await webSocketService.connect(
        WebSocketConstants.url,
        timeout: WebSocketConstants.connectTimeout,
      );
      if (session != _session) return;

      _subscription = stream.listen(
        _onMessage,
        onError: (e) {
          debugPrint('socket error: $e');
          _onConnectionLost(session);
        },
        onDone: () {
          debugPrint('socket done');
          _onConnectionLost(session);
        },
        cancelOnError: true,
      );
      status.value = SocketStatus.connected;
      _restartSilenceTimer();
      _sendProductIds();
    } catch (_) {
      _onConnectionLost(session);
    }
  }

  void disconnect() {
    _tearDown();
    _attempts = 0;
    status.value = SocketStatus.disconnected;
  }

  void setAutoReconnect(bool value) {
    autoReconnect.value = value;
    if (!value && status.value == SocketStatus.reconnecting) disconnect();
  }

  /// Replaces the whole subscription set (used after a full data reload).
  void resetSubscriptions(Iterable<String> productIds) {
    _productIds
      ..clear()
      ..addAll(productIds);
    prices.removeWhere((id, _) => !_productIds.contains(id));
    _sendProductIds();
  }

  double priceOf(String productId, double fallback) =>
      prices[productId]?.price ?? fallback;

  DateTime? updatedAtOf(String productId) => prices[productId]?.updatedAt;

  void _sendProductIds() {
    if (status.value != SocketStatus.connected || _productIds.isEmpty) return;
    webSocketService.send(
      jsonEncode({
        'type': WebSocketConstants.initProductsType,
        'productIds': _productIds.toList(),
      }),
    );
  }

  void _onMessage(dynamic event) {
    _attempts = 0;
    _restartSilenceTimer();

    try {
      final data = jsonDecode(event as String) as Map<String, dynamic>;
      if (data['type'] != WebSocketConstants.priceUpdateType) return;

      final updatedAt = DateTime.parse(data['timestamp'] as String).toLocal();
      final updates = <String, PriceUpdateModel>{};
      for (final item in data['products'] as List<dynamic>) {
        final update = PriceUpdateModel.fromJson(
          item as Map<String, dynamic>,
          updatedAt,
        );
        updates[update.productId] = update;
      }
      if (updates.isEmpty) return;

      prices.addAll(updates);
      lastUpdate.value = updatedAt;
    } on FormatException {
      // A malformed message must not break the live connection.
      debugPrint('PriceSocket: malformed message ignored: $e');
    } on TypeError {
      // Same for a message with unexpected field types.
      debugPrint('PriceSocket: unexpected message shape ignored: $e');
    }
  }

  void _onConnectionLost(int session) {
    if (session != _session) return;
    _tearDown();

    if (!autoReconnect.value) {
      status.value = SocketStatus.disconnected;
      return;
    }

    status.value = SocketStatus.reconnecting;
    // Exponential backoff: 1, 2, 4, 8, 16, 30, 30...
    final seconds = min(
      1 << min(_attempts, 5),
      WebSocketConstants.maxReconnectDelaySeconds,
    );
    _attempts++;
    _reconnectTimer = Timer(Duration(seconds: seconds), connect);
  }

  void _restartSilenceTimer() {
    final session = _session;
    _silenceTimer?.cancel();
    _silenceTimer = Timer(
      WebSocketConstants.silenceTimeout,
      () => _onConnectionLost(session),
    );
  }

  void _tearDown() {
    _session++;
    _reconnectTimer?.cancel();
    _silenceTimer?.cancel();
    _subscription?.cancel();
    _subscription = null;
    webSocketService.disconnect();
  }

  void unsubscribe(String productId) {
    _productIds.remove(productId);
    prices.remove(productId);
    _sendProductIds();
  }

  void clearPrices() {
    prices.clear();
    lastUpdate.value = null;
  }
}
