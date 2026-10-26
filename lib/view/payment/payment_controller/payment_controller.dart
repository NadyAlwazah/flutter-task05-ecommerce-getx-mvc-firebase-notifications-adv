import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PaymentController extends GetxController {
  final NotificationSenderServices notificationSenderServices;

  PaymentController({required this.notificationSenderServices});

  final nameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvcController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();

  File? cardImage;

  @override
  void onClose() {
    nameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvcController.dispose();
    super.onClose();
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      cardImage = File(image.path);
      update();
    }
  }

  @override
  void onInit() {
    super.onInit();

    nameController.addListener(update);
    cardNumberController.addListener(update);
    expiryDateController.addListener(update);
  }

  Future<void> confirmOrderAndNotify() async {
    if (!formKey.currentState!.validate()) return;

    await Get.find<CartController>().clearCart();

    Get.offAllNamed(AppRoutes.kOrderSuccess);

    _sendOrderConfirmedNotification();
  }

  Future<void> _sendOrderConfirmedNotification() async {
    try {
      final fcmToken = await Get.find<NotificationManager>().getLatestToken();
      if (fcmToken == null || fcmToken.isEmpty) return;

      final userName =
          Get.find<AuthService>().currentUser?.displayName ?? 'User';

      await notificationSenderServices.sendNotificationToSelectedToken(
        fcToken: fcmToken,
        title: AppStrings.orderConfirmedTitle,
        body: '$userName, ${AppStrings.orderConfirmedBody}',
      );
    } catch (e) {
      log('Order notification failed: $e');
    }
  }
}
