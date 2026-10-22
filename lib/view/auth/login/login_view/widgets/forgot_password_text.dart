import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class ForgotPasswordText extends StatelessWidget {
  final VoidCallback? onTap;

  const ForgotPasswordText({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        AppStrings.forgotPassword,
        style: Styles.textStyle12W900Lato.copyWith(color: AppColors.primary),
      ),
    );
  }
}
