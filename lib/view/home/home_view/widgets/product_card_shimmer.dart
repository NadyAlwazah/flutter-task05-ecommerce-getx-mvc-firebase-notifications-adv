import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/shimmer_box.dart';
import 'package:shimmer/shimmer.dart';

class ProductCardShimmer extends StatelessWidget {
  const ProductCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 208.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.backgroundItem,
              borderRadius: BorderRadius.circular(AppSize.radius30),
            ),
            child: Center(
              // مكان الصورة
              child: ShimmerBox(
                width: 120.w,
                height: 120.h,
                borderRadius: 12.r,
              ),
            ),
          ),

          AppGap.h(18),

          /// مكان العنوان
          Center(
            child: ShimmerBox(width: 140.w, height: 16.h, borderRadius: 8.r),
          ),

          AppGap.h4,

          /// مكان السعر
          Center(
            child: ShimmerBox(width: 70.w, height: 14.h, borderRadius: 8.r),
          ),
        ],
      ),
    );
  }
}
