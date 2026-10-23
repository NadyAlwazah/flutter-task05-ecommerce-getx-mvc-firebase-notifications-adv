import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_svg_icon.dart';

class HomeFilterAndSortSection extends StatelessWidget {
  const HomeFilterAndSortSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(AppStrings.filterAndSort, style: Styles.textStyle14W900Lato),

        AppGap.w(15),

        CustomSvgIcon(
          asset: AppIcons.filterSvg,
          width: AppSize.icon24,
          height: AppSize.icon24,
        ),

        const Spacer(),

        CustomSvgIcon(
          asset: AppIcons.gridViewSvg,
          width: AppSize.icon18,
          height: AppSize.icon18,
        ),

        AppGap.w(10),

        Container(
          width: AppSize.icon18,
          height: AppSize.icon18,
          color: Colors.black,
        ),
      ],
    );
  }
}
