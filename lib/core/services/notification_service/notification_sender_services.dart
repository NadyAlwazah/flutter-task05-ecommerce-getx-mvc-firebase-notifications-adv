import 'dart:convert';
import 'dart:developer';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firebase_service_account.dart';
import 'package:get/get.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

class NotificationSenderServices extends GetxService {
  static const String projectId = FirebaseServiceAccount.projectId;

  final serviceData = FirebaseServiceAccount.data;

  Future<void> sendNotificationToSelectedToken({
    required String fcToken,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    if (fcToken.trim().isEmpty) {
      throw ArgumentError('FCM token is empty');
    }

    final serviceAccount = jsonDecode(serviceData) as Map<String, dynamic>;

    final credentials = auth.ServiceAccountCredentials.fromJson(serviceAccount);

    final client = await auth.clientViaServiceAccount(credentials, [
      'https://www.googleapis.com/auth/firebase.messaging',
    ]);

    try {
      final response = await client.post(
        Uri.parse(
          'https://fcm.googleapis.com/v1/projects/$projectId/messages:send',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': {
            'token': fcToken.trim(),
            'notification': {'title': title, 'body': body},
            if (data != null) 'data': data,
            'android': {
              'priority': 'high',
              'notification': {'sound': 'default'},
            },
          },
        }),
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          'Failed to send notification. '
          '${response.statusCode}: ${response.body}',
        );
      }

      log('Notification sent successfully');
    } catch (e) {
      log('Error sending notification: $e');
      rethrow;
    } finally {
      client.close();
    }
  }
}
