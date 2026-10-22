import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';

class AuthGradientContainer extends StatelessWidget {
  const AuthGradientContainer({
    super.key,
    required this.child,
    required this.heightContainer,
  });

  final Widget child;
  final double heightContainer;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: heightContainer.h,
      width: double.infinity,
      padding: EdgeInsets.only(left: 45.w),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
        ),
      ),
      child: child,
    );
  }
}
