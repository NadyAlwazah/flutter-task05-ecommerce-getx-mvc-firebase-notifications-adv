import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';

class CustomCheckBox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final double sizeContainer;
  final double sizeIcon;

  const CustomCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    this.sizeContainer = 16,
    this.sizeIcon = 14,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Container(
        width: sizeContainer.r,
        height: sizeContainer.r,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.33.r),
          border: Border.all(width: 1, color: const Color(0xFFE0E0E0)),
        ),
        child: Center(
          child: value
              ? SvgPicture.asset(
                  AppIcons.checkSvg,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                  width: sizeIcon.r,
                  height: sizeIcon.r,
                )
              : null,
        ),
      ),
    );
  }
}
