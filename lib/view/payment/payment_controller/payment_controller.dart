import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/persist_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/pick_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/security/native_security_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/model/notification_item_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/image_picker/image_picker_bottom_sheet.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PaymentController extends GetxController {
  final NotificationSenderServices notificationSenderServices;
  final NativeSecurityService nativeSecurityService;
  PaymentController({
    required this.notificationSenderServices,
    required this.nativeSecurityService,
  });

  final nameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvcController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  File? cardImage;

  bool isCheckingSecurity = false;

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
    if (isCheckingSecurity) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    isCheckingSecurity = true;
    update();

    try {
      //  فحص الأمان قبل الدفع
      final isRooted = await nativeSecurityService.isDeviceRooted();
      log('🔐 Root check result: $isRooted');

      if (isRooted) {
        AppSnackbar.error(
          title: AppStrings.securityAlertTitle,
          message: AppStrings.paymentBlockedRootedDevice,
        );
        return;
      }

      //  الجهاز آمن: إكمال الدفع
      await Get.find<CartController>().clearCart();
      await _clearLocalCardImage();
      unawaited(_sendOrderConfirmedNotification());
      Get.offAllNamed(AppRoutes.kOrderSuccess);
    } catch (e) {
      log('Payment failed: $e');
      AppSnackbar.error(
        title: AppStrings.paymentFailedTitle,
        message: AppStrings.paymentFailedMessage,
      );
    } finally {
      isCheckingSecurity = false;
      if (!isClosed) update();
    }
  }

  Future<void> _sendOrderConfirmedNotification() async {
    try {
      final authService = Get.find<AuthService>();
      final fcmToken = await authService.getCurrentUserFcmToken();

      if (fcmToken == null || fcmToken.isEmpty) return;

      final userName = authService.currentUser?.displayName ?? 'User';

      const title = AppStrings.orderConfirmedTitle;
      final body = '$userName, ${AppStrings.orderConfirmedBody}';

      await notificationSenderServices.sendNotificationToSelectedToken(
        fcToken: fcmToken,
        title: title,
        body: body,
      );

      await Get.find<NotificationManager>().saveNotification(
        userId: authService.currentUser!.uid,
        notification: NotificationItemModel(
          title: title,
          body: body,
          createdAt: DateTime.now(),
        ),
      );
    } catch (e) {
      log('Order notification failed: $e');
    }
  }
}
