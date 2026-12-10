import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/validators.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/model/notification_item_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class LoginController extends GetxController with StatusMixin {
  final AuthService authService;
  final NotificationManager notificationManager;
  LoginController({
    required this.authService,
    required this.notificationManager,
  });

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

    changeStatus(StatusClass.isLoading);

    final result = await authService.signIn(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      rememberMe: rememberMe,
    );

    await result.fold(
      (failure) async {
        changeStatus(StatusClass.getAnotherError(message: failure.message));

        AppSnackbar.error(message: failure.message);

        log(failure.message);
      },
      (_) async {
        //!
        // await Get.find<NotificationManager>().syncTokenToFirestore();
        // ارفع التوكن للمستخدم الذي سجّل دخوله للتو
        await notificationManager.uploadTokenIfLoggedIn();

        changeStatus(StatusClass.success);

        Get.offAllNamed(AppRoutes.kHome);

        _sendWelcomeNotification();
      },
    );
  }

  Future<void> _sendWelcomeNotification() async {
    try {
      final fcmToken = await authService.getCurrentUserFcmToken();

      if (fcmToken == null || fcmToken.isEmpty) return;

      final userName = authService.currentUser?.displayName ?? 'User';

      final title = '${AppStrings.welcome} $userName 👋';
      final body = '$userName, ${AppStrings.loginCompletedSuccessfully}';

      await Get.find<NotificationSenderServices>()
          .sendNotificationToSelectedToken(
            fcToken: fcmToken,
            title: title,
            body: body,
          );

      await notificationManager.saveNotification(
        userId: authService.currentUser!.uid,
        notification: NotificationItemModel(
          title: title,
          body: body,
          createdAt: DateTime.now(),
        ),
      );
    } catch (e) {
      log('Welcome notification failed: $e');
    }
  }
}
