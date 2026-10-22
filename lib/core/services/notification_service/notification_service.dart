import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background notification
}

class NotificationService extends GetxService {
  NotificationService();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// منشان وقت منكون فاتحين التطبيق يوصل الإشعار
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// قناة إشعارات الأندرويد
  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
        'jeeb_high_importance',
        'High Importance Notifications',
        description: 'Used for important app notifications',
        importance: Importance.high,
      );

  /// مسؤول عن تهيئة الإشعارات
  Future<void> initialize({required Function(String token) onToken}) async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    await _requestPermissions();
    await _initializeLocalNotifications();
    await _configureForegroundMessages();
    await _configureNotificationClickHandling();
    await _loadInitialToken(onToken);
    _listenTokenRefresh(onToken);
  }

  Future<void> _requestPermissions() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
  }

  Future<void> _loadInitialToken(Function(String token) onToken) async {
    try {
      final token = await _messaging.getToken();
      log('FCM Token => $token');

      if (token != null && token.isNotEmpty) {
        onToken(token);
      }
    } catch (e) {
      // يحصل عند غياب Google Play أو الإنترنت؛ لا نوقف التطبيق
      log('FCM getToken failed: $e');
    }
  }

  void _listenTokenRefresh(Function(String token) onToken) {
    _messaging.onTokenRefresh.listen((token) {
      if (token.isNotEmpty) {
        onToken(token);
      }
    });
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosSettings = DarwinInitializationSettings();

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (details) {
        _handleLocalNotificationClick(details.payload);
      },
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_androidChannel);
  }

  Future<void> _configureForegroundMessages() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: false,
          badge: true,
          sound: true,
        );

    FirebaseMessaging.onMessage.listen((message) async {
      await _showForegroundNotification(message);
    });
  }

  Future<void> _configureNotificationClickHandling() async {
    FirebaseMessaging.onMessageOpenedApp.listen(_handleRemoteMessageClick);

    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      _handleRemoteMessageClick(initialMessage);
    }
  }

  void _handleRemoteMessageClick(RemoteMessage message) {
    _navigateFromData(message.data);
  }

  void _handleLocalNotificationClick(String? payload) {
    if (payload == null || payload.isEmpty) {
      return;
    }

    try {
      final decoded = jsonDecode(payload);

      if (decoded is Map<String, dynamic>) {
        _navigateFromData(decoded);
      } else if (decoded is Map) {
        _navigateFromData(decoded.cast<String, dynamic>());
      }
    } catch (_) {
      // Ignore malformed payloads silently.
    }
  }

  void _navigateFromData(Map<String, dynamic> data) {
    final type = data['type'];
    // final String? id = data['id'];

    if (type == null) {
      return;
    }

    switch (type) {
      case 'order':
        // Navigate to order screen
        break;

      case 'delivery':
        // Navigate to delivery screen
        break;

      default:
        log('Unknown notification type: $type');
    }
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    await _localNotificationsPlugin.show(
      id: message.hashCode,

      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: jsonEncode(message.data),
    );
  }
}
