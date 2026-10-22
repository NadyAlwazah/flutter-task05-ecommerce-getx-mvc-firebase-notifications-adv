import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:get/get.dart';

class HaveAnAccountWidget extends StatelessWidget {
  const HaveAnAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          AppStrings.alreadyHaveAccount,
          style: Styles.textStyle14W900Lato.copyWith(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),

        GestureDetector(
          onTap: () => Get.back(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.login,
                style: Styles.textStyle14W900Lato.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Container(width: 35.w, height: 1, color: Colors.white),
            ],
          ),
        ),
      ],
    );
  }
}
