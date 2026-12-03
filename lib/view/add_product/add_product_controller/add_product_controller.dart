import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/supabase_storage_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/failure_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/persist_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/pick_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/supabase_storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/image_picker/image_picker_bottom_sheet.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddProductController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;
  final SupabaseStorageService storageService;
  AddProductController({
    required this.firestoreServices,
    required this.storageService,
  });

  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();

  String? selectedCategory;

  File? imageProduct;

  void changeCategory(String? category) {
    selectedCategory = category;
    update();
  }

  Future<void> addProduct() async {
    if (!formKey.currentState!.validate()) return;

    if (imageProduct == null) {
      AppSnackbar.error(message: AppStrings.pleaseUploadProductImage);
      return;
    }

    if (selectedCategory == null) {
      AppSnackbar.error(message: AppStrings.pleaseSelectCategory);
      return;
    }

    changeStatus(StatusClass.isLoading);

    final productId = DateTime.now().millisecondsSinceEpoch.toString();

    final imagePath = SupabaseStoragePaths.productImage(
      productId,
      imageProduct!.path,
    );

    final imageUrl = await _uploadProductImage(imagePath);

    if (imageUrl == null) {
      changeStatus(StatusClass.init);
      return;
    }

    final product = ProductModel(
      id: productId,
      title: titleController.text.trim(),
      price: double.tryParse(priceController.text.trim()) ?? 0,
      description: descriptionController.text.trim(),
      category: selectedCategory!,
      image: imageUrl,
      imagePath: imagePath,
      creationAt: DateTime.now().toIso8601String(),
    );

    final result = await firestoreServices.setData(
      path: '${FirestorePaths.products}/$productId',
      data: product.toJson(),
    );

    result.fold(
      (failure) async {
        await _rollbackImage(imagePath);

        log(failure.message);

        changeStatus(failure.toStatusClass());

        AppSnackbar.error(message: failure.message);
      },
      (_) async {
        titleController.clear();
        descriptionController.clear();
        priceController.clear();

        try {
          await imageProduct?.delete();
        } catch (_) {}

        imageProduct = null;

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

  Future<void> pickProductImage(ImageSource source) async {
    final image = await pickImage(source);

    if (image == null) return;

    await imageProduct?.delete();

    imageProduct = await persistImage(
      image,
      prefix: AppConstants.productsBucket,
    );

    update();
  }

  void showImagePicker() {
    Get.bottomSheet(
      ImagePickerBottomSheet(
        onSelected: pickProductImage,
        title: AppStrings.uploadProductImage,
        subtitle: AppStrings.chooseHowYouWantToAddYourProductImage,
      ),
      backgroundColor: Colors.transparent,
    );
  }

  Future<String?> _uploadProductImage(String imagePath) async {
    final result = await storageService.uploadImage(
      file: imageProduct!,
      bucket: AppConstants.productsBucket,
      path: imagePath,
    );

    return result.fold((failure) {
      AppSnackbar.error(message: failure.message);
      return null;
    }, (url) => url);
  }

  Future<void> _rollbackImage(String imagePath) async {
    try {
      await storageService.deleteImage(
        bucket: AppConstants.productsBucket,
        path: imagePath,
      );
    } catch (e) {
      log('Rollback failed: $e');
    }
  }

  @override
  void onClose() {
    try {
      imageProduct?.delete();
    } catch (_) {}
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();

    super.onClose();
  }
}
