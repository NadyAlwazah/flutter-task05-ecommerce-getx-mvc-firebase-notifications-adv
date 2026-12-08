import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class ProductRatingWidget extends StatelessWidget {
  const ProductRatingWidget({super.key, this.rating = 4.5});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          rating.floor(),
          (index) => Padding(
            padding: EdgeInsets.only(right: 3.w),
            child: Icon(
              Icons.star,
              color: const Color(0xFFFCDD8D),
              size: AppSize.icon18,
            ),
          ),
        ),

        if (rating % 1 != 0)
          Icon(
            Icons.star_half,
            color: const Color(0xFFFCDD8D),
            size: AppSize.icon18,
          ),

        AppGap.w4,

        Text(
          '($rating)',
          style: Styles.textStyle11W400Lato.copyWith(
            color: const Color(0xFFC4C4C4),
          ),
        ),
      ],
    );
  }
}
