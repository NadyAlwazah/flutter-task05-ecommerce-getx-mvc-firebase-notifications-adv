import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:get/get.dart';

class LoginHeaderContent extends StatelessWidget {
  const LoginHeaderContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppGap.h(64),

        InkWell(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),

        AppGap.h(65),

        Text(
          AppStrings.welcomeBack,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        AppGap.h(20),

        Text(
          AppStrings.loginDescription,
          style: Styles.textStyle14W900Lato.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),

        AppGap.h(95),

        Text(
          AppStrings.login.toUpperCase(),
          style: Styles.textStyle18W900Lato.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
