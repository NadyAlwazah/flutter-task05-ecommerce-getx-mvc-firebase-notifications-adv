import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/config/env.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InitializeBinding extends Bindings {
  @override
  void dependencies() {}

  static Future<void> init() async {
    await Firebase.initializeApp();
    await _initializeSupabase();
    await Get.putAsync(() => StorageService().init(), permanent: true);

    Get.put(AuthService(), permanent: true);
    Get.put(FirestoreServices(), permanent: true);

    Get.put(
      NotificationManager(
        storageService: Get.find<StorageService>(),
        authService: Get.find<AuthService>(),
        firestoreServices: Get.find<FirestoreServices>(),
      ),
      permanent: true,
    );

    Get.put(NotificationService(), permanent: true);
    Get.lazyPut(() => NotificationSenderServices(), fenix: true);

    await _initializeNotifications();
  }

  static Future<void> _initializeNotifications() async {
    try {
      await Get.find<NotificationService>().initialize(
        onToken: (token) async {
          await Get.find<NotificationManager>().compareToken(
            generatedFcmToken: token,
          );
        },
      );
    } catch (e) {
      log('Notification init failed: $e');
    }
  }

  static Future<void> _initializeSupabase() async {
    try {
      await Supabase.initialize(
        publishableKey: Env.supabaseKey,
        url: Env.supabaseUrl,
      );

      debugPrint('Supabase Initialized');
      debugPrint('URL empty? ${Env.supabaseUrl.isEmpty}');
    } catch (e, s) {
      debugPrint('Supabase Error: $e');
      debugPrintStack(stackTrace: s);
    }
  }
}
