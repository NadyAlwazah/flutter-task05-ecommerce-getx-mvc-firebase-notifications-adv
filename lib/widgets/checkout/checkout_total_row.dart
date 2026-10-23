import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:get/get.dart';

import 'checkout_info_row.dart';

class CheckoutTotalRow extends StatelessWidget {
  const CheckoutTotalRow({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      builder: (controller) {
        return CheckoutInfoRow(
          title: AppStrings.totalCost,
          value: '\$${controller.totalPrice.toStringAsFixed(2)}',
          valueColor: Colors.deepPurple,
        );
      },
    );
  }
}
