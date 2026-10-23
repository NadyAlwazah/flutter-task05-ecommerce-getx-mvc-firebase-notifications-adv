import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/shimmer_box.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesListViewShimmer extends StatelessWidget {
  const CategoriesListViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35.h,
      child: Stack(
        children: [
          /// الخط السفلي العام
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(height: 1.h, color: AppColors.backgroundItem),
          ),

          Shimmer.fromColors(
            baseColor: AppColors.shimmerBase,
            highlightColor: AppColors.shimmerHighlight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, _) => SizedBox(width: 44.w),
              itemBuilder: (context, index) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ShimmerBox(width: 70.w, height: 20.h, borderRadius: 8.r),

                    AppGap.h(11),

                    ShimmerBox(width: 45.w, height: 3.h, borderRadius: 10.r),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
