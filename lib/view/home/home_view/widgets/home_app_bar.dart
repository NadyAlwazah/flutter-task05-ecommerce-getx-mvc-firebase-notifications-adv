import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/icon_with_badge.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/connection_status_icon.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/controllers/notification_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_svg_icon.dart';
import 'package:get/get.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.onMenuTap});
  final VoidCallback onMenuTap;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      elevation: 0,
      automaticallyImplyLeading: false, //! الغاء زر الرجوع الافتراضي
      titleSpacing: 0, //! title الافتراضي حول ال  spacing الغاء ال
      actions: const [
        SizedBox.shrink(),
      ], //! من اجل عدم ظهور ايقونة ال دروير الافتراضيه
      title: Padding(
        padding: AppPadding.h30,
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      AppStrings.appName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.textStyle24W900Lato,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  const ConnectionStatusIcon(),
                  SizedBox(width: 6.w),
                ],
              ),
            ),

            GetX<NotificationController>(
              builder: (controller) {
                return IconWithBadge(
                  count: controller.unreadNotificationsCount,
                  child: CustomSvgIcon(
                    onTap: () => Get.toNamed(AppRoutes.kNotifications),
                    asset: AppIcons.notificationSvg,
                    width: AppSize.icon24,
                    height: AppSize.icon24,
                  ),
                );
              },
            ),

            AppGap.w24,

            GetBuilder<CartController>(
              builder: (controller) {
                return IconWithBadge(
                  isLoading: !controller.isCartLoaded,
                  count: controller.totalItemsCount,
                  child: CustomSvgIcon(
                    onTap: () => Get.toNamed(AppRoutes.kCart),
                    asset: AppIcons.cartSvg,
                    width: AppSize.icon24,
                    height: AppSize.icon24,
                  ),
                );
              },
            ),

            AppGap.w24,
            CustomSvgIcon(
              onTap: () => Get.toNamed(AppRoutes.kFavorites),

              asset: AppIcons.favoriteSvg,
              width: AppSize.icon24,
              height: AppSize.icon24,
            ),

            AppGap.w24,

            CustomSvgIcon(
              onTap: () => Get.toNamed(AppRoutes.kSearch),

              asset: AppIcons.searchSvg,
              width: AppSize.icon18,
              height: AppSize.icon18,
            ),

            AppGap.w24,

            CustomSvgIcon(
              onTap: onMenuTap,
              asset: AppIcons.menuSvg,
              width: 20.w,
              height: 12.h,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
