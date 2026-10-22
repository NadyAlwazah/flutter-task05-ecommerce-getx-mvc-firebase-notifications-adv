import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';

class NotificationManager {
  NotificationManager({
    required this.storageService,
    required this.authService,
    required this.firestoreServices,
  });

  final StorageService storageService;
  final AuthService authService;
  final FirestoreServices firestoreServices;

  // مفتاح يمثل: آخر توكن رُفع بنجاح لهذا المستخدم
  String _uploadedTokenKey(String uid) => '${AppKeys.kFcmToken}_uploaded_$uid';

  /// يُستدعى عند وصول توكن جديد (أول تشغيل أو تحديث)
  Future<void> compareToken({required String generatedFcmToken}) async {
    final currentToken = storageService.read<String>(AppKeys.kFcmToken);

    if (generatedFcmToken != currentToken) {
      await storageService.write(AppKeys.kFcmToken, generatedFcmToken);
    }

    await uploadTokenIfLoggedIn();
  }

  /// يرفع التوكن فقط إذا لم يكن مرفوعًا مسبقًا لهذا المستخدم
  Future<void> uploadTokenIfLoggedIn() async {
    final user = authService.currentUser;
    if (user == null) return;

    String? token = storageService.read<String>(AppKeys.kFcmToken);

    if (token == null || token.isEmpty) {
      token = await FirebaseMessaging.instance.getToken();
      if (token == null || token.isEmpty) return;
      await storageService.write(AppKeys.kFcmToken, token);
    }

    final uploadedKey = _uploadedTokenKey(user.uid);

    // نفس التوكن مرفوع فعلًا لهذا المستخدم، لا داعي لأي عملية
    if (storageService.read<String>(uploadedKey) == token) return;

    try {
      await firestoreServices.setData(
        path: 'users/${user.uid}',
        data: {'fcmToken': token},
      );

      // نسجّل "تم الرفع" بعد نجاح الكتابة فقط
      await storageService.write(uploadedKey, token);
    } catch (e) {
      log('FCM token upload failed: $e'); // سيُعاد المحاولة لاحقًا
    }
  }
}
