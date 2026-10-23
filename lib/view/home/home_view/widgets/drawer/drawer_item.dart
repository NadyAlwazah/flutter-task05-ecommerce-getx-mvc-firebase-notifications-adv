import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    this.icon,
    this.svgPath,
    required this.title,
    this.height = 20,
    this.onTap,
  });

  final IconData? icon;
  final String? svgPath;
  final String title;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      minLeadingWidth: 20.w,
      onTap: onTap,
      leading: svgPath != null
          ? SvgPicture.asset(
              svgPath!,
              width: 20.w,
              height: height.h,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            )
          : Icon(icon, color: Colors.white, size: AppSize.icon22),
      title: Text(
        title,
        style: Styles.textStyle14W900Lato.copyWith(color: Colors.white),
      ),
    );
  }
}
