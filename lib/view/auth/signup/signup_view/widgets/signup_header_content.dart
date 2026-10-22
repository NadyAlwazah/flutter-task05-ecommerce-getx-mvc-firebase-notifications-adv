import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_view/widgets/have_an_account_widget.dart';
import 'package:get/get.dart';

class SignUpHeaderContent extends StatelessWidget {
  const SignUpHeaderContent({super.key});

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

        AppGap.h(58),

        Text(
          AppStrings.getStartedWithGeeta,
          style: Styles.textStyle24W900Lato.copyWith(color: Colors.white),
        ),

        AppGap.h8,
        const HaveAnAccountWidget(),

        AppGap.h(77),

        Text(
          AppStrings.register,
          style: Styles.textStyle18W900Lato.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
