import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/widgets/cart_list_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/widgets/live_cart_total.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_bottom_sheet.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.h30,

      child: Column(
        children: [
          const Expanded(child: CartListView()),

          GetBuilder<CartController>(
            builder: (controller) {
              return CustomButton(
                onPressed: () {
                  Get.bottomSheet(
                    const CheckoutBottomSheet(),
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                  );
                },
                radius: AppSize.radius56,
                text: AppStrings.goToCheckout,
                icon: Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: AppSize.icon22,
                ),
                textColor: Colors.white,
                // trailing: CheckoutPriceWidget(price: controller.totalPrice),
                trailing: const LiveCartTotal(),
              );
            },
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
