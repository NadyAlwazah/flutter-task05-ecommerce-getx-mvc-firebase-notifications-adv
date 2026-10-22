import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/widgets/or_divider.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';

class AuthButtonsSection extends StatelessWidget {
  final VoidCallback onLoginPressed;
  final VoidCallback onRegisterPressed;

  const AuthButtonsSection({
    super.key,
    required this.onLoginPressed,
    required this.onRegisterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomButton(
          text: AppStrings.login.toUpperCase(),
          onPressed: onLoginPressed,
          radius: AppSize.radius56,
          backgroundColor: Colors.transparent,
          withSide: true,
        ),

        AppGap.h13,

        const OrDivider(),

        AppGap.h13,

        CustomButton(
          text: AppStrings.register,
          onPressed: onRegisterPressed,
          radius: AppSize.radius56,

          textColor: Colors.white,
        ),
      ],
    );
  }
}
