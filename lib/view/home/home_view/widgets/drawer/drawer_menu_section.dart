import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:get/get.dart';

import 'drawer_item.dart';

class DrawerMenuSection extends StatelessWidget {
  const DrawerMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DrawerItem(
          svgPath: AppIcons.cartSvg,
          title: AppStrings.orders,
          onTap: () => Get.toNamed(AppRoutes.kCart),
        ),
        DrawerItem(
          svgPath: AppIcons.favoriteSvg,
          title: AppStrings.wishlist,
          onTap: () => Get.toNamed(AppRoutes.kFavorites),
        ),
        const DrawerItem(
          svgPath: AppIcons.locationSvg,
          title: AppStrings.deliveryAddress,
        ),
        DrawerItem(
          svgPath: AppIcons.paymentCardSvg,
          title: AppStrings.paymentMethods,
          height: 13.45,
          onTap: () => Get.toNamed(AppRoutes.kAddCard),
        ),
        const DrawerItem(
          svgPath: AppIcons.promoCordSvg,
          title: AppStrings.promoCard,
        ),
        const DrawerItem(
          svgPath: AppIcons.bellSvg,
          title: AppStrings.notifications,
        ),
        const DrawerItem(icon: Icons.help_outline, title: AppStrings.help),
        const DrawerItem(icon: Icons.info_outline, title: AppStrings.about),
      ],
    );
  }
}
