import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/formatters/time_formatter.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/product_price_text.dart';
import 'package:get/get.dart';

class LiveProductPrice extends GetView<PriceSocketController> {
  final ProductModel product;
  final Color color;
  final CrossAxisAlignment alignment;
  final bool showUpdatedAt;

  const LiveProductPrice({
    super.key,
    required this.product,
    required this.color,
    this.alignment = CrossAxisAlignment.center,
    this.showUpdatedAt = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final updatedAt = controller.updatedAtOf(product.id);

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: alignment,
        children: [
          ProductPriceText(
            price: controller.priceOf(product.id, product.price),
            color: color,
          ),

          if (showUpdatedAt) ...[
            AppGap.h4,
            Text(
              updatedAt == null
                  ? AppStrings.waitingForUpdate
                  : '${AppStrings.updated} ${TimeFormatter.hms(updatedAt)}',
              style: Styles.textStyle11W400Lato.copyWith(color: Colors.grey),
            ),
          ],
        ],
      );
    });
  }
}
