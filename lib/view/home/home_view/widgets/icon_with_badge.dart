import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';

class IconWithBadge extends StatelessWidget {
  const IconWithBadge({
    super.key,
    required this.child,
    required this.count,
    this.isLoading = false,
  });

  final Widget child;
  final int count;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,

        Positioned(
          top: -2,
          left: -2,
          child: isLoading
              ? AppLoader(radius: 8.r)
              : Container(
                  width: 15.r,
                  height: 15.r,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$count',
                      style: Styles.textStyle10W800Lato.copyWith(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
