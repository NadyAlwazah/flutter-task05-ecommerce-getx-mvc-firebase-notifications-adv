import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/splash/splash_controller/splash_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/splash/splash_view/widgets/custom_page_indicator.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        /// Background Image
        Image.asset(AppImages.splashJpg, fit: BoxFit.cover),

        Positioned(
          bottom: 50.h,
          left: 0,
          right: 0,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              /// Logo Text
              Text(
                AppStrings.appName,
                style: Styles.textStyle24W900Lato.copyWith(
                  fontSize: 108.sp,
                  color: Colors.white,
                ),
              ),

              AppGap.h12,

              /// Button
              SizedBox(
                width: 222.w,
                child: CustomButton(
                  text: AppStrings.shopNow,
                  textColor: Colors.white,
                  onPressed: () async {
                    Get.find<SplashController>().checkLoginStatus();
                  },
                  radius: AppSize.radius56,
                  backgroundColor: Colors.transparent,
                  withSide: true,
                  borderColor: Colors.white,
                ),
              ),

              SizedBox(height: 70.h),

              // Page Indicator
              const CustomPageIndicator(),
            ],
          ),
        ),
      ],
    );
  }
}
