import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/order_status/widgets/alert_circle_icon.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class OrderFailedViewBody extends StatelessWidget {
  const OrderFailedViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 49.0.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppGap.h(100),

            const AlertCircleIcon(),

            AppGap.h(40),

            Text(
              AppStrings.orderFailedTitle,
              style: Styles.textStyle24W900Lato,
              textAlign: TextAlign.center,
            ),
            AppGap.h(15),

            Text(
              AppStrings.orderFailedMessage,
              style: Styles.textStyle12W500Lato.copyWith(
                color: AppColors.secondText,
              ),
              textAlign: TextAlign.center,
            ),

            AppGap.h(38),

            CustomButton(
              onPressed: () {},
              radius: AppSize.radius56,
              text: AppStrings.retry,
              textColor: Colors.white,
            ),

            TextButton.icon(
              onPressed: () {
                Get.offAllNamed(AppRoutes.kHome);
              },
              icon: Icon(
                Icons.arrow_back_outlined,
                size: AppSize.icon22,
                color: Colors.black,
              ),
              label: Text(
                AppStrings.backToHome,
                style: Styles.textStyle12W900Lato.copyWith(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
