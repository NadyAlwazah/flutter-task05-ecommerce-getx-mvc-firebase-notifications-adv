import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';

class ShareButton extends StatelessWidget {
  final VoidCallback? onTap;

  const ShareButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46.r,
        height: 46.r,
        decoration: const BoxDecoration(
          color: AppColors.backgroundItem,
          shape: BoxShape.circle,
        ),
        child: Center(child: SvgPicture.asset(AppIcons.shareSvg)),
      ),
    );
  }
}
