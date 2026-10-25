import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MastercardLogo extends StatelessWidget {
  const MastercardLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58.w,
      height: 42.h,
      child: Stack(
        children: [
          // Yellow
          Positioned(
            left: 20.w,
            top: 0,
            child: Container(
              width: 32.35.w,
              height: 40.h,
              decoration: const BoxDecoration(
                color: Color(0xFFFFD25F),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Orange
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 32.35.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF24E1E).withOpacity(.9),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
