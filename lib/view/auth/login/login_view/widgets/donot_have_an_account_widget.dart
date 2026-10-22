import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:get/get.dart';

class DonotHaveAnAccountWidget extends StatelessWidget {
  const DonotHaveAnAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.notRegisteredYet,
          style: Styles.textStyle12W500Lato.copyWith(
            color: AppColors.secondText,
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.kSignup);
          },
          child: Text(
            AppStrings.createAccount,
            style: Styles.textStyle12W500Lato.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
