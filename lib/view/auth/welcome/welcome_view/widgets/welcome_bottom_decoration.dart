import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';

class WelcomeBottomDecoration extends StatelessWidget {
  const WelcomeBottomDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250.w,
      height: 110.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 10.h,
            right: 0,
            child: Image.asset(AppImages.welcomeBottomLayer1, width: 250.w),
          ),

          Positioned(
            bottom: 8.h,
            right: 0,
            child: Image.asset(AppImages.welcomeBottomLayer2, width: 250.w),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(AppImages.welcomeBottomLayer3, width: 250.w),
          ),
        ],
      ),
    );
  }
}
