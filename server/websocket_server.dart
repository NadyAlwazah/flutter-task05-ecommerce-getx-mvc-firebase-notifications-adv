import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';

const int port = 8080;
const double basePrice = 50.0;
const double minPrice = 50.0;
const double maxPrice = 120.0;
const Duration updateInterval = Duration(seconds: 4);

final Random _random = Random();
final Set<WebSocket> _clients = <WebSocket>{};

/// productId -> latest price. Filled by the clients' `init_products` message.
final Map<String, double> _prices = <String, double>{};
String _updatedAt = _now();

Future<void> main() async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  debugPrint('WebSocket server running on ws://0.0.0.0:$port');

  Timer.periodic(updateInterval, (_) => _updatePrices());

  await for (final request in server) {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response
        ..statusCode = HttpStatus.badRequest
        ..write('WebSocket connections only');
      unawaited(request.response.close());
      continue;
    }
    unawaited(_acceptClient(request));
  }
}

Future<void> _acceptClient(HttpRequest request) async {
  try {
    final socket = await WebSocketTransformer.upgrade(request);
    // Drops clients that vanished without closing (Wi-Fi off, app killed).
    socket.pingInterval = const Duration(seconds: 10);
    _clients.add(socket);
    debugPrint('Client connected (${_clients.length} online)');

    socket.listen(
      (data) => _handleMessage(socket, data),
      onError: (Object error) {
        debugPrint('Client error: $error');
        _removeClient(socket);
      },
      onDone: () => _removeClient(socket),
      cancelOnError: true,
    );

    _send(socket, _snapshot());
  } catch (error) {
    debugPrint('Upgrade failed: $error');
  }
}

void _handleMessage(WebSocket socket, dynamic data) {
  try {
    final message = jsonDecode(data as String) as Map<String, dynamic>;
    if (message['type'] != 'init_products') return;

    for (final id in message['productIds'] as List<dynamic>) {
      _prices.putIfAbsent(id.toString(), () => basePrice);
    }
    debugPrint('Tracking ${_prices.length} products');
    _send(socket, _snapshot());
  } catch (error) {
    debugPrint('Invalid message ignored: $error');
  }
}

void _updatePrices() {
  _updatedAt = _now();
  _prices.updateAll((_, _) => _randomPrice());
  if (_clients.isEmpty) return;

  final message = _snapshot();
  for (final client in _clients.toList()) {
    _send(client, message);
  }
  debugPrint(
    '$_updatedAt  sent ${_prices.length} prices to ${_clients.length}',
  );
}

double _randomPrice() {
  final value = minPrice + _random.nextDouble() * (maxPrice - minPrice);
  return double.parse(value.toStringAsFixed(2));
}

String _snapshot() => jsonEncode({
  'type': 'price_update',
  'timestamp': _updatedAt,
  'products': [
    for (final entry in _prices.entries)
      {'productId': entry.key, 'price': entry.value},
  ],
});

void _send(WebSocket socket, String message) {
  if (socket.readyState != WebSocket.open) {
    _removeClient(socket);
    return;
  }
  socket.add(message);
}

void _removeClient(WebSocket socket) {
  if (_clients.remove(socket)) {
    debugPrint('Client disconnected (${_clients.length} online)');
  }
}

String _now() => DateTime.now().toUtc().toIso8601String();
