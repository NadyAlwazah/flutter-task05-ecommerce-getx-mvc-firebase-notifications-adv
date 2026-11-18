import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/validators.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text_form_field.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/form_label.dart';

class SignupFormFields extends StatelessWidget {
  const SignupFormFields({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.commercialNameController,
    required this.commercialAccountController,
    required this.onPickLicense,
    required this.storeLicense,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController commercialNameController;
  final TextEditingController commercialAccountController;

  final VoidCallback onPickLicense;

  final File? storeLicense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.h45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FormLabel(text: AppStrings.yourName),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: nameController,
            hintText: AppStrings.hintFullName,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: AppColors.hintText,
            ),
            textInputType: TextInputType.name,
            validator: Validators.validateFullName,
            prefixIcon: SizedBox(
              width: AppSize.icon24,
              height: AppSize.icon24,
              child: Center(child: SvgPicture.asset(AppIcons.personSvg)),
            ),
          ),

          const SizedBox(height: 24),

          const FormLabel(text: AppStrings.emailAddress),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: emailController,
            hintText: AppStrings.hintEmail,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: AppColors.hintText,
            ),
            textInputType: TextInputType.emailAddress,
            validator: Validators.validateEmail,
            prefixIcon: SizedBox(
              width: AppSize.icon24,
              height: AppSize.icon24,
              child: Center(child: SvgPicture.asset(AppIcons.emailSvg)),
            ),
          ),

          const SizedBox(height: 24),

          const FormLabel(text: AppStrings.password),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: passwordController,
            hintText: AppStrings.hintPassword,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: AppColors.hintText,
            ),
            textInputType: TextInputType.text,
            obscureText: true,
            validator: Validators.validateApiPassword,
            prefixIcon: SizedBox(
              width: AppSize.icon24,
              height: AppSize.icon24,
              child: Center(child: SvgPicture.asset(AppIcons.lockSvg)),
            ),
          ),

          const SizedBox(height: 24),

          // Commercial Name
          const FormLabel(text: AppStrings.commercialName),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: commercialNameController,
            hintText: AppStrings.hintCommerialName,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: AppColors.hintText,
            ),
            textInputType: TextInputType.text,
            prefixIcon: const Icon(Icons.storefront_outlined),
            validator: (value) => Validators.validateRequiredField(
              value,
              fieldName: AppStrings.commercialName,
            ),
          ),

          const SizedBox(height: 24),

          // Commercial Account
          const FormLabel(text: AppStrings.commercialAccount),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: commercialAccountController,
            hintText: AppStrings.hintCommerialAccount,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: AppColors.hintText,
            ),
            textInputType: TextInputType.text,
            prefixIcon: const Icon(Icons.badge_outlined),
            validator: (value) => Validators.validateRequiredField(
              value,
              fieldName: AppStrings.commercialAccount,
            ),
          ),

          const SizedBox(height: 24),

          // Store License
          const FormLabel(text: AppStrings.storeLicense),
          const SizedBox(height: 11),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onPickLicense,
              icon: const Icon(Icons.upload_file),
              label: const Text(AppStrings.uploadStoreLicense),
            ),
          ),
          if (storeLicense != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                storeLicense!,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
