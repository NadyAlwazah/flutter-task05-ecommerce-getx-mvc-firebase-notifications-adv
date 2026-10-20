import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/widgets/auth_buttons_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/widgets/welcome_bags_decoration.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/widgets/welcome_bottom_decoration.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/widgets/welcome_top_decoration.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text.dart';

import 'package:get/get.dart';

class WelcomeViewBody extends StatelessWidget {
  const WelcomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        /// Background Image
        Opacity(
          opacity: 0.1,
          child: Image.asset(AppImages.welcomeJpg, fit: BoxFit.cover),
        ),

        /// Top Decoration
        const Positioned(top: 0, left: 0, child: WelcomeTopDecoration()),

        /// Bottom Decoration
        const Positioned(bottom: 0, right: 0, child: WelcomeBottomDecoration()),

        // Bags
        const WelcomeBagsDecoration(),

        Column(
          children: [
            AppGap.h(100),
            Text(
              AppStrings.appName,
              style: Styles.textStyle24W900Lato.copyWith(fontSize: 34.sp),
            ),

            AppGap.h(120),
            CustomText(
              text: AppStrings.welcomeTitle,
              style: Styles.textStyle24W900Lato,
            ),

            AppGap.h(17),
            CustomText(
              text: AppStrings.welcomeDescription,
              style: Styles.textStyle14W900Lato.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            AppGap.h(80),

            SizedBox(
              width: 222.w,
              child: AuthButtonsSection(
                onLoginPressed: () => Get.toNamed(AppRoutes.kLogin),
                onRegisterPressed: () => Get.toNamed(AppRoutes.kSignup),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
