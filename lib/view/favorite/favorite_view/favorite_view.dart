import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_view/widgets/favorite_view_body.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_bottom_sheet.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_app_bar.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.favorite,
        centerTitle: true,
        showLeading: true,
        onTapLeading: () => Get.back(),
      ),
      body: Padding(
        padding: AppPadding.h30,
        child: Column(
          children: [
            const Expanded(child: FavoriteViewBody()),

            CustomButton(
              icon: SvgPicture.asset(
                AppIcons.cartSvg,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              text: AppStrings.addAllToCart,
              textColor: Colors.white,
              radius: AppSize.radius56,
              onPressed: () {
                final favoritesController = Get.find<FavoritesController>();
                final productsController = Get.find<ProductsController>();
                final cartController = Get.find<CartController>();

                final favoriteProducts = productsController.allProducts
                    .where(
                      (product) =>
                          favoritesController.favoriteIds.contains(product.id),
                    )
                    .toList();

                for (final product in favoriteProducts) {
                  cartController.addToCart(product.id);
                }

                Get.bottomSheet(
                  const CheckoutBottomSheet(),
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                );
              },
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
