import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class CheckoutInfoRow extends StatelessWidget {
  const CheckoutInfoRow({
    super.key,
    required this.title,
    this.value,
    this.valueWidget,
    this.valueColor = Colors.deepPurple,
    this.onTap,
  });

  final String title;
  final String? value;
  final Widget? valueWidget;
  final Color valueColor;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Text(title, style: Styles.textStyle14W900Lato),
          const Spacer(),
          valueWidget ??
              Text(
                value ?? '',
                style: Styles.textStyle14W900Lato.copyWith(color: valueColor),
              ),
          AppGap.w(10),
          Icon(Icons.chevron_right, size: 30.r, color: AppColors.primary),
        ],
      ),
    );
  }
}
