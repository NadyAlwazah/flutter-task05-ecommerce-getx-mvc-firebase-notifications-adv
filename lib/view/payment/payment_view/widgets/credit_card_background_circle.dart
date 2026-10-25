import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreditCardBackgroundCircle extends StatelessWidget {
  const CreditCardBackgroundCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: -90,
      top: -80.h,
      child: Container(
        width: 335.w,
        height: 331.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(.08),
        ),
      ),
    );
  }
}
