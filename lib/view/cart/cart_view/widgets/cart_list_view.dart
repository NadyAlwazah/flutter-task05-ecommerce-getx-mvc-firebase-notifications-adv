import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/widgets/cart_empty_state.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/widgets/cart_item_card.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:get/get.dart';

class CartListView extends StatelessWidget {
  const CartListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      autoRemove: false,
      builder: (cartController) {
        log(identityHashCode(cartController).toString());
        if (cartController.status == StatusClass.isLoading) {
          return const Center(child: AppLoader());
        }

        if (cartController.cartItems.isEmpty) {
          return const CartEmptyState();
        }

        final productsController = Get.find<ProductsController>();

        return CustomScrollView(
          slivers: [
            SliverList.builder(
              itemCount: cartController.cartItems.length,
              itemBuilder: (context, index) {
                final cartItem = cartController.cartItems[index];

                final product = productsController.allProducts
                    .where((product) => product.id == cartItem.productId)
                    .firstOrNull;

                if (product == null) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: EdgeInsets.only(bottom: 20.h),
                  child: CartItemCard(
                    product: product,
                    quantity: cartItem.quantity,
                    onIncrease: () {
                      cartController.increaseQuantity(product.id);
                    },
                    onDecrease: () {
                      cartController.decreaseQuantity(product.id);
                    },
                    onRemove: () {
                      cartController.removeFromCart(product.id);
                    },
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
