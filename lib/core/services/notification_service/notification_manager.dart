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

  // مفتاح يمثل آخر توكن رُفع بنجاح لهذا المستخدم
  String _uploadedTokenKey(String uid) => '${AppKeys.kFcmToken}_uploaded_$uid';

  /// كتابة محلية آمنة فشلها لا يوقف بقية العمليات
  Future<void> _safeWrite(String key, String value) async {
    try {
      await storageService.write(key, value);
    } catch (e) {
      log('Storage write failed for $key: $e');
    }
  }

  /// يُستدعى عند وصول توكن جديد (أول تشغيل أو تحديث)
  Future<void> compareToken({required String generatedFcmToken}) async {
    final currentToken = storageService.read<String>(AppKeys.kFcmToken);

    if (generatedFcmToken != currentToken) {
      await _safeWrite(AppKeys.kFcmToken, generatedFcmToken);
    }

    await uploadTokenIfLoggedIn(token: generatedFcmToken);
  }

  /// يرفع التوكن فقط إذا لم يكن مرفوعاً مسبقاً لهذا المستخدم
  Future<void> uploadTokenIfLoggedIn({String? token}) async {
    final user = authService.currentUser;
    if (user == null) return;

    token ??= storageService.read<String>(AppKeys.kFcmToken);

    if (token == null || token.isEmpty) {
      try {
        token = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        log('FCM getToken failed: $e');
        return;
      }
      if (token == null || token.isEmpty) return;
      await _safeWrite(AppKeys.kFcmToken, token);
    }

    final uploadedKey = _uploadedTokenKey(user.uid);

    // نفس التوكن مرفوع فعلًا لهذا المستخدم لا داعي لأي عملية
    if (storageService.read<String>(uploadedKey) == token) return;

    try {
      await firestoreServices.setData(
        path: 'users/${user.uid}',
        data: {'fcmToken': token},
      );
    } catch (e) {
      log('FCM token upload failed: $e');
      return;
    }

    await _safeWrite(uploadedKey, token);
  }

  /// يرجع أحدث توكن أولا ثم المحلي كاحتياط

  Future<String?> getLatestToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null && token.isNotEmpty) return token;
    } catch (e) {
      log('getToken failed: $e');
    }
    return storageService.read<String>(AppKeys.kFcmToken);
  }
}

//?        بشكل جيد لأن Single Responsibility Principle (SRP) هذاالكلاس يطبق Design ومن ناحية ال
//?    (حفظه، مقارنته، ورفعه) FCM Token  مسؤوليته الوحيدة هي إدارة
//?    .مستقلة Services مفصولة في Firestoreبينما التخزين والمصادقة و

// compareToken()
// 1- .يقرأ التوكن المحلي
// 2- .يقارن مع الجديد
// 3- .يحفظ الجديد إن تغيّر
// 4- .Firestore يحاول رفعه إلى

// uploadTokenIfLoggedIn()
// 1- .يتأكد من وجود مستخدم
// 2- .يحصل على التوكن
// 3- .يجلب توكن جديد عند الحاجة
// 4- .يتأكد أنه غير مرفوع سابقاً
// 5- .Firestore يرفعه إلى
// 6- .يحفظ أنه تم رفعه
