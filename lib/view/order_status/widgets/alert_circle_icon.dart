import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';

class AlertCircleIcon extends StatelessWidget {
  const AlertCircleIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135.r,
      height: 135.r,
      decoration: BoxDecoration(
        color: const Color(0xFFFFADAD).withValues(alpha: 0.4),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: AppPadding.all25,
        child: Icon(
          Icons.priority_high_outlined,
          color: const Color(0xFFEFA9A9),
          size: 60.r,
        ),
      ),
    );
  }
}
