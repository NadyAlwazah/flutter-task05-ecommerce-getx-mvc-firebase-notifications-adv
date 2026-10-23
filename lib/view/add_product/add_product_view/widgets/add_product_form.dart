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
    required this.imageController,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;
  final TextEditingController imageController;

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

        CustomTextFormField(
          controller: imageController,
          hintText: AppStrings.hintImageUrl,
          textInputType: TextInputType.url,
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.imageUrl,
          ),
          borderColor: AppColors.border,
        ),
      ],
    );
  }
}
