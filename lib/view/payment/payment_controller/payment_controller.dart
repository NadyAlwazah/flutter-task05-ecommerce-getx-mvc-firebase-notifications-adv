import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';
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

  @override
  void onClose() {
    nameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvcController.dispose();
    super.onClose();
  }

  Future<void> confirmOrderAndNotify() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final name = nameController.text.trim();
    final cardNumber = cardNumberController.text.trim();
    final expiryDate = expiryDateController.text.trim();
    final cvc = cvcController.text.trim();

    log('Name: $name');
    log('Card Number: $cardNumber');
    log('Expiry Date: $expiryDate');
    log('CVC: $cvc');

    final fcmToken = Get.find<StorageService>().read<String>(AppKeys.kFcmToken);

    log('Token: $fcmToken');

    if (fcmToken != null && fcmToken.isNotEmpty) {
      await notificationSenderServices.sendNotificationToSelectedToken(
        fcToken: fcmToken,
        title: AppStrings.orderConfirmedTitle,
        body: AppStrings.orderConfirmedBody,
      );
    }

    await Get.find<CartController>().clearCart();

    Get.offAllNamed(AppRoutes.kOrderSuccess);
  }
}
