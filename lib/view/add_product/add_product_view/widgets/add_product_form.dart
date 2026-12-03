import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/validators.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text_form_field.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/form_label.dart';

class AddProductForm extends StatelessWidget {
  const AddProductForm({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.priceController,
    this.imageProduct,
    required this.onPickImage,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;

  final VoidCallback onPickImage;
  final File? imageProduct;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FormLabel(text: AppStrings.productTitle),
        const SizedBox(height: 8),

        CustomTextFormField(
          controller: titleController,
          hintText: AppStrings.hintProductTitle,
          textInputType: TextInputType.text,
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.productTitle,
          ),
          borderColor: AppColors.border,
        ),

        const SizedBox(height: 16),

        const FormLabel(text: AppStrings.description),
        const SizedBox(height: 8),

        CustomTextFormField(
          controller: descriptionController,
          hintText: AppStrings.hintDescription,
          textInputType: TextInputType.text,
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.description,
          ),
          borderColor: AppColors.border,
        ),

        const SizedBox(height: 16),

        const FormLabel(text: AppStrings.price),
        const SizedBox(height: 8),

        CustomTextFormField(
          controller: priceController,
          hintText: AppStrings.hintPrice,
          textInputType: TextInputType.number,
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.price,
          ),
          borderColor: AppColors.border,
        ),

        const SizedBox(height: 16),

        const FormLabel(text: AppStrings.imageUrl),
        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onPickImage,
            icon: const Icon(Icons.upload_file),
            label: const Text(AppStrings.uploadProductImage),
          ),
        ),
        if (imageProduct != null) ...[
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              imageProduct!,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ],
    );
  }
}
