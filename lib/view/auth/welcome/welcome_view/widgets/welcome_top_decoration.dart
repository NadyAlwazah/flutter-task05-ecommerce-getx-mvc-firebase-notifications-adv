import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';

class WelcomeTopDecoration extends StatelessWidget {
  const WelcomeTopDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 182.5.w,
      height: 158.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -12.h,
            left: 0,
            child: Image.asset(AppImages.welcomeTopLayer1, width: 182.5.w),
          ),

          Positioned(
            top: -10.h,
            left: 0,
            child: Image.asset(AppImages.welcomeTopLayer2, width: 162.w),
          ),

          Positioned(
            top: -8.h,
            left: 0,
            child: Image.asset(AppImages.welcomeTopLayer3, width: 141.5.w),
          ),
        ],
      ),
    );
  }
}
