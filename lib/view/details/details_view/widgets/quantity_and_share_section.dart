import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_controller/product_details_controller.dart';
import 'package:get/get.dart';

import 'quantity_selector.dart';
import 'share_button.dart';

class QuantityAndShareSection extends StatelessWidget {
  const QuantityAndShareSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GetBuilder<ProductDetailsController>(
          builder: (controller) {
            return QuantitySelector(
              quantity: controller.quantity,
              onIncrease: controller.incrementQuantity,
              onDecrease: controller.decrementQuantity,
            );
          },
        ),

        const Spacer(),

        ShareButton(onTap: () {}),
      ],
    );
  }
}
