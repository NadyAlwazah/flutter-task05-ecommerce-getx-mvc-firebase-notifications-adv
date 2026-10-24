import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_info_row.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_place_order_button.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_total_row.dart';
import 'package:get/get.dart';

import '../../core/constants/app_gap.dart';

class CheckoutBottomSheet extends StatelessWidget {
  const CheckoutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 540.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 27.h),
            child: Row(
              children: [
                Text(AppStrings.checkout, style: Styles.textStyle18W900Lato),
                const Spacer(),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close, color: AppColors.secondText),
                ),
              ],
            ),
          ),

          Divider(height: 40.h),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CheckoutInfoRow(
                    title: AppStrings.delivery,
                    value: AppStrings.selectMethod,
                  ),

                  Divider(height: 40.h),

                  CheckoutInfoRow(
                    title: AppStrings.payment,
                    valueWidget: SvgPicture.asset(AppIcons.cardSvg),
                    onTap: () => Get.toNamed(AppRoutes.kAddCard),
                  ),

                  Divider(height: 40.h),

                  const CheckoutInfoRow(
                    title: AppStrings.promoCard,
                    value: AppStrings.pickDiscount,
                  ),

                  Divider(height: 40.h),

                  const CheckoutTotalRow(),

                  Divider(height: 40.h),

                  const Spacer(),

                  Center(
                    child: Text(
                      AppStrings.agreeToTermsAndConditions,
                      textAlign: TextAlign.center,
                      style: Styles.textStyle11W400Lato.copyWith(
                        color: AppColors.secondText,
                      ),
                    ),
                  ),

                  AppGap.h(35),

                  CheckoutPlaceOrderButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.kOrderSuccess);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
