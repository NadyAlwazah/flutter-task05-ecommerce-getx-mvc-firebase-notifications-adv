import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/failure_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class AddProductController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;

  AddProductController({required this.firestoreServices});

  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();

  String? selectedCategory;

  void changeCategory(String? category) {
    selectedCategory = category;
    update();
  }

  Future<void> addProduct() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedCategory == null) {
      AppSnackbar.error(message: AppStrings.pleaseSelectCategory);
      return;
    }

    changeStatus(StatusClass.isLoading);

    final productId = DateTime.now().millisecondsSinceEpoch.toString();

    final product = ProductModel(
      id: productId,
      title: titleController.text.trim(),
      price: double.tryParse(priceController.text.trim()) ?? 0,
      description: descriptionController.text.trim(),
      category: selectedCategory!,
      image: imageController.text.trim(),
      creationAt: DateTime.now().toIso8601String(),
    );

    final result = await firestoreServices.setData(
      path: '${FirestorePaths.products}/$productId',
      data: product.toJson(),
    );

    result.fold(
      (failure) {
        log(failure.message);

        changeStatus(failure.toStatusClass());

        AppSnackbar.error(message: failure.message);
      },
      (_) {
        titleController.clear();
        descriptionController.clear();
        priceController.clear();
        imageController.clear();

        selectedCategory = null;

        changeStatus(StatusClass.success);

        Get.find<HomeController>().getHomeData();

        Get.back(result: true);

        AppSnackbar.success(message: AppStrings.addProductSuccess);
      },
    );
  }

  void resetState() {
    selectedCategory = null;
    changeStatus(StatusClass.init);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    imageController.dispose();

    super.onClose();
  }
}
