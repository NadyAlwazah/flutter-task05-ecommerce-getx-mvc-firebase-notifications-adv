import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/shimmer_box.dart';
import 'package:shimmer/shimmer.dart';

class DrawerProfileSectionShimmer extends StatelessWidget {
  const DrawerProfileSectionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.v8,
      child: Shimmer.fromColors(
        baseColor: AppColors.shimmerBase,
        highlightColor: AppColors.shimmerHighlight,
        child: Row(
          children: [
            ShimmerBox(width: 64.r, height: 64.r, borderRadius: 50.r),

            AppGap.w16,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ShimmerBox(width: 100.w, height: 20.h, borderRadius: 8.r),

                      AppGap.w(14),

                      ShimmerBox(width: 20.w, height: 20.h),
                    ],
                  ),

                  AppGap.h8,

                  ShimmerBox(width: 140.w, height: 14.h, borderRadius: 50.r),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
