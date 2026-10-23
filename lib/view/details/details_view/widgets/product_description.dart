import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:readmore/readmore.dart';

class ProductDescription extends StatelessWidget {
  final String description;

  const ProductDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.description.toUpperCase(),
          style: Styles.textStyle10W800Lato,
        ),

        AppGap.h(1),

        ReadMoreText(
          description,
          trimLines: 4,
          trimMode: TrimMode.Line,
          trimCollapsedText: AppStrings.detail,
          trimExpandedText: AppStrings.less,
          moreStyle: Styles.textStyle12W900Lato.copyWith(
            decoration: TextDecoration.underline,
            color: Colors.black,
            fontWeight: FontWeight.w800,
          ),
          lessStyle: Styles.textStyle12W900Lato.copyWith(
            decoration: TextDecoration.underline,
            color: Colors.black,
            fontWeight: FontWeight.w800,
          ),
          style: Styles.textStyle12W500Lato.copyWith(
            color: const Color(0xFF9A9A9A),
            height: 1.9.h,
          ),
        ),
      ],
    );
  }
}
