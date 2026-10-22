import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';

class AuthHeaderDecorations extends StatelessWidget {
  const AuthHeaderDecorations({
    super.key,
    required this.personTop,
    required this.personRight,
    required this.personWidth,
    required this.personHeight,
    required this.brushTop,
    required this.brushRight,
    required this.brushWidth,
    required this.brushHeight,
  });

  final double personTop;
  final double personRight;
  final double personWidth;
  final double personHeight;

  final double brushTop;
  final double brushRight;
  final double brushWidth;
  final double brushHeight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: personRight.w,
          top: personTop.h,
          child: Opacity(
            opacity: 0.2,
            child: Image.asset(
              AppImages.authPersonJpg,
              width: personWidth.w,
              height: personHeight.h,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          right: brushRight.w,
          top: brushTop.h,
          child: Image.asset(
            AppImages.welcomeBrushDecorationJpg,
            width: brushWidth.w,
            height: brushHeight.h,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
