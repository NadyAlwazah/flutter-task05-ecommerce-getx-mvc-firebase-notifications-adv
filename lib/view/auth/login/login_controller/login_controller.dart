import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

import '../../../../core/classes/status_class.dart';
import '../../../../core/classes/validators.dart';
import '../../../../core/extensions/firebase_auth_exception_extension.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/auth_service.dart';

class LoginController extends GetxController with StatusMixin {
  final AuthService _authService;

  LoginController({required this._authService});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final showEmailError = false.obs;

  bool rememberMe = false;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void onEmailChanged(String value) {
    showEmailError.value =
        value.isNotEmpty && Validators.validateEmail(value) != null;
  }

  void changeRememberMe(bool value) {
    rememberMe = value;
    update();
  }

  Future<void> login() async {
    if (status == StatusClass.isLoading) return;

    if (!formKey.currentState!.validate()) return;

    try {
      changeStatus(StatusClass.isLoading);

      await _authService.signIn(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      //!
      // await Get.find<NotificationManager>().syncTokenToFirestore();
      // ارفع التوكن للمستخدم الذي سجّل دخوله للتو
      await Get.find<NotificationManager>().uploadTokenIfLoggedIn();

      final token = Get.find<StorageService>().read<String>(AppKeys.kFcmToken);

      log("Token $token");
      if (token != null && token.isNotEmpty) {
        await Get.find<NotificationSenderServices>()
            .sendNotificationToSelectedToken(
              fcToken: token,
              title: 'Welcome 👋',
              body: 'Login completed successfully',
            );
      }

      changeStatus(StatusClass.success);

      Get.offAllNamed(AppRoutes.kHome);
    } on FirebaseAuthException catch (e) {
      changeStatus(e.toStatusClass());

      AppSnackbar.error(status.message ?? 'Login Failed');

      log(e.toString());
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));

      AppSnackbar.error(status.message ?? 'Something went wrong');

      log(e.toString());
    }
  }
}
