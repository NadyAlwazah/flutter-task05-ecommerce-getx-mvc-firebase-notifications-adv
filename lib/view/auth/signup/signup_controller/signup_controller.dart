import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/firebase_auth_exception_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

import '../../../../core/classes/status_class.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/services/firestore_services.dart';
import '../../../../models/user_model.dart';

class SignupController extends GetxController with StatusMixin {
  SignupController({required this.authService, required this.firestore});

  final AuthService authService;
  final FirestoreServices firestore;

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

    try {
      changeStatus(StatusClass.isLoading);

      final credential = await authService.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final user = UserModel(
        id: credential.user!.uid,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        avatar: AppConstants.defaultAvatar,
      );

      await firestore.setData(
        path: FirestorePaths.user(credential.user!.uid),
        data: user.toJson(),
      );

      changeStatus(StatusClass.success);

      Get.back();

      AppSnackbar.success(status.message ?? 'Signup Success');
    } on FirebaseAuthException catch (e) {
      changeStatus(e.toStatusClass());

      AppSnackbar.error(status.message ?? 'Sign up Failed');
      log(e.toString());
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));

      AppSnackbar.error(status.message ?? 'Something went wrong');

      log(e.toString());
    }
  }
}
