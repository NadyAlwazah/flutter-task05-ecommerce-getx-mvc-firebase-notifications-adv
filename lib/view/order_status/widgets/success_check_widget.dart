import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';

class SuccessCheckWidget extends StatelessWidget {
  const SuccessCheckWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135.r,
      height: 135.r,
      decoration: BoxDecoration(
        color: const Color(0xFFA9DFBF),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: AppPadding.all25,
        child: SvgPicture.asset(AppIcons.successCheckSvg),
      ),
    );
  }
}
