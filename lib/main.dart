import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/initialized_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_pages.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_service.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InitializeBinding.init();
  // InitializeBinding().dependencies();
  // Get.find<StorageService>().clear();
  //!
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
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 875),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.backgroundColor),
        initialBinding: InitializeBinding(),
        initialRoute: AppRoutes.kSplash,
        getPages: AppPages.getPages,
      ),
    );
  }
}
