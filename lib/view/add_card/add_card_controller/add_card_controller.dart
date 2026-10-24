import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddCardController extends GetxController {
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

  void addCard() {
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
  }
}
