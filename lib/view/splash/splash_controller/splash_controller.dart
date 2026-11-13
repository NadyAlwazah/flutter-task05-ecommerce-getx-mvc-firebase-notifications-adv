import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final AuthService authService;

  SplashController({required this.authService});

  Future<void> checkLoginStatus() async {
    if (authService.isLoggedIn && authService.rememberMe) {
      Get.offAllNamed(AppRoutes.kHome);
      return;
    }

    await authService.signOut();

    Get.offAllNamed(AppRoutes.kWelcome);
  }
}
