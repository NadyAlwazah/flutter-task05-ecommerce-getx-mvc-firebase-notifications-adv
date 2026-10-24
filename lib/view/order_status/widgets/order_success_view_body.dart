import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_images.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/order_status/widgets/success_check_widget.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class OrderSuccessViewBody extends StatelessWidget {
  const OrderSuccessViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: AppPadding.h45,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(AppImages.celebrationBackgroundJpg),

                Positioned(top: 115.h, child: const SuccessCheckWidget()),
              ],
            ),

            AppGap.h(70),

            Text(
              AppStrings.orderPlacedTitle,
              style: Styles.textStyle24W900Lato,
              textAlign: TextAlign.center,
            ),

            AppGap.h(30),

            Text(
              AppStrings.orderPlacedMessage,
              style: Styles.textStyle12W500Lato.copyWith(
                color: AppColors.secondText,
              ),
              textAlign: TextAlign.center,
            ),

            AppGap.h(62.33),

            CustomButton(
              onPressed: () {},
              radius: AppSize.radius56,
              text: AppStrings.placeOrder,
              icon: SvgPicture.asset(AppIcons.deliverySvg),
              textColor: Colors.white,
            ),

            AppGap.h16,

            CustomButton(
              onPressed: () {},
              radius: AppSize.radius56,
              text: AppStrings.continueShopping,
              textColor: Colors.white,
            ),

            Padding(
              padding: EdgeInsets.only(right: 10.w),
              child: TextButton.icon(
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
                  style: Styles.textStyle12W900Lato.copyWith(
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
