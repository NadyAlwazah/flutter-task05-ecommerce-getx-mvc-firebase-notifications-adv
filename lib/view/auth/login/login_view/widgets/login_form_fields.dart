import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/validators.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_controller/login_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text_form_field.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/form_label.dart';
import 'package:get/get.dart';

class LoginFormFields extends GetView<LoginController> {
  const LoginFormFields({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.h45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FormLabel(text: AppStrings.emailAddress),
          const SizedBox(height: 11),

          Obx(
            () => CustomTextFormField(
              controller: emailController,
              hintText: AppStrings.hintEmail,
              hintStyle: Styles.textStyle13W400Lato.copyWith(
                color: const Color(0xFFAEAEAE),
              ),
              textInputType: TextInputType.emailAddress,
              validator: Validators.validateEmail,
              onChanged: controller.onEmailChanged,
              prefixIcon: SizedBox(
                width: AppSize.icon24,
                height: AppSize.icon24,
                child: Center(child: SvgPicture.asset(AppIcons.emailSvg)),
              ),
              suffixIcon: controller.showEmailError.value
                  ? Padding(
                      padding: const EdgeInsets.all(15),
                      child: CircleAvatar(
                        radius: AppSize.radius15,
                        backgroundColor: AppColors.primary,
                        child: Icon(
                          Icons.priority_high_rounded,
                          color: Colors.white,
                          size: AppSize.icon18,
                        ),
                      ),
                    )
                  : null,
            ),
          ),

          const SizedBox(height: 24),

          const FormLabel(text: AppStrings.password),
          const SizedBox(height: 11),

          CustomTextFormField(
            controller: passwordController,
            hintText: AppStrings.hintPassword,
            hintStyle: Styles.textStyle13W400Lato.copyWith(
              color: const Color(0xFFAEAEAE),
            ),
            textInputType: TextInputType.text,
            obscureText: true,
            validator: Validators.validateApiPassword,
            prefixIcon: SizedBox(
              width: 24.r,
              height: 24.r,
              child: Center(child: SvgPicture.asset(AppIcons.lockSvg)),
            ),
          ),
        ],
      ),
    );
  }
}
