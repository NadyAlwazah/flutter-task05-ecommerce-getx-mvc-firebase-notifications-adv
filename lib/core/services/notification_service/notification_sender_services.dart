import 'dart:convert';
import 'dart:developer';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firebase_service_account.dart';
import 'package:get/get.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

class NotificationSenderServices extends GetxService {
  static const String _projectId = FirebaseServiceAccount.projectId;
  static const List<String> _scopes = [
    'https://www.googleapis.com/auth/firebase.messaging',
  ];
  static final Uri _endpoint = Uri.parse(
    'https://fcm.googleapis.com/v1/projects/$_projectId/messages:send',
  );

  auth.AutoRefreshingAuthClient? _client;

  ///  مرة واحدة ويعيد استخدامه  client ينشئ الـ
  Future<auth.AutoRefreshingAuthClient> _getClient() async {
    if (_client != null) return _client!;

    final credentials = auth.ServiceAccountCredentials.fromJson(
      jsonDecode(FirebaseServiceAccount.data) as Map<String, dynamic>,
    );

    return _client = await auth.clientViaServiceAccount(credentials, _scopes);
  }

  Future<void> sendNotificationToSelectedToken({
    required String fcToken,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    final token = fcToken.trim();
    if (token.isEmpty) {
      throw ArgumentError.value(fcToken, 'fcToken', 'FCM token is empty');
    }

    try {
      final client = await _getClient();

      final response = await client.post(
        _endpoint,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(
          _buildPayload(token: token, title: title, body: body, data: data),
        ),
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          'Failed to send notification. '
          '${response.statusCode}: ${response.body}',
        );
      }

      log('Notification sent successfully', name: 'NotificationSender');
    } catch (e, st) {
      log(
        'Error sending notification: $e',
        name: 'NotificationSender',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  Map<String, dynamic> _buildPayload({
    required String token,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) {
    return {
      'message': {
        'token': token,
        'notification': {'title': title, 'body': body},

        if (data != null && data.isNotEmpty)
          'data': data.map((k, v) => MapEntry(k, v.toString())),
        'android': {
          'priority': 'high',
          'notification': {'sound': 'default'},
        },
      },
    };
  }

  @override
  void onClose() {
    _client?.close();
    _client = null;
    super.onClose();
  }
}
