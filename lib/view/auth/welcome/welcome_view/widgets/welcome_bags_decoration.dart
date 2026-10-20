import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';

class WelcomeBagsDecoration extends StatelessWidget {
  const WelcomeBagsDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 69.w,
          top: 235.h,
          child: SvgPicture.asset(AppIcons.bagWelcomeSvg),
        ),
        Positioned(
          left: 40.w,
          top: 216.h,
          child: SvgPicture.asset(AppIcons.bagWelcomeSvg),
        ),
        Positioned(
          left: 40.w,
          top: 247.h,
          child: SvgPicture.asset(AppIcons.bagWelcomeSvg),
        ),
      ],
    );
  }
}
