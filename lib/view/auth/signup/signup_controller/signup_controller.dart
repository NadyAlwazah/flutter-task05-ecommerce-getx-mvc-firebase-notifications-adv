import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/user_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class SignupController extends GetxController with StatusMixin {
  final AuthService authService;
  final FirestoreServices firestore;

  SignupController({required this.authService, required this.firestore});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> signUp() async {
    if (status == StatusClass.isLoading) return;

    if (!formKey.currentState!.validate()) return;

    changeStatus(StatusClass.isLoading);

    final authResult = await authService.signUp(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    await authResult.fold(
      (failure) async {
        changeStatus(StatusClass.getAnotherError(message: failure.message));

        AppSnackbar.error(failure.message);

        log(failure.message);
      },
      (credential) async {
        await credential.user?.updateDisplayName(nameController.text.trim());

        final user = UserModel(
          id: credential.user!.uid,
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          avatar: AppConstants.defaultAvatar,
        );

        final firestoreResult = await firestore.setData(
          path: FirestorePaths.user(credential.user!.uid),
          data: user.toJson(),
        );

        firestoreResult.fold(
          (failure) {
            changeStatus(StatusClass.getAnotherError(message: failure.message));

            AppSnackbar.error(failure.message);

            log(failure.message);
          },
          (_) {
            changeStatus(StatusClass.success);

            Get.back();

            AppSnackbar.success('Signup Success');
          },
        );
      },
    );
  }
}
