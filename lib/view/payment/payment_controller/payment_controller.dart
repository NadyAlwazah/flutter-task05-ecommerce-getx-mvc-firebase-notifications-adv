import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/persist_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/pick_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/image_picker/image_picker_bottom_sheet.dart';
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

  File? cardImage;

  @override
  void onClose() {
    nameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvcController.dispose();
    super.onClose();
  }

  Future<void> pickCardImage(ImageSource source) async {
    final image = await pickImage(source);

    if (image == null) return;

    final oldImage = cardImage;

    cardImage = await persistImage(image, prefix: AppConstants.storeCardImage);

    try {
      await oldImage?.delete();
    } catch (_) {}

    update();
  }

  void showCardPicker() {
    Get.bottomSheet(
      ImagePickerBottomSheet(
        onSelected: pickCardImage,
        title: AppStrings.uploadCardImage,
        subtitle: AppStrings.chooseHowYouWantToAddYourCardImage,
      ),
      backgroundColor: Colors.transparent,
    );
  }

  Future<void> _clearLocalCardImage() async {
    try {
      await cardImage?.delete();
    } catch (e) {
      log('Failed to delete local card image: $e');
    }

    cardImage = null;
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

    await _clearLocalCardImage();

    _sendOrderConfirmedNotification();
  }

  Future<void> _sendOrderConfirmedNotification() async {
    try {
      final authService = Get.find<AuthService>();
      final fcmToken = await authService.getCurrentUserFcmToken();
      // final fcmToken = await Get.find<NotificationManager>().getLatestToken();
      if (fcmToken == null || fcmToken.isEmpty) return;

      final userName = authService.currentUser?.displayName ?? 'User';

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
