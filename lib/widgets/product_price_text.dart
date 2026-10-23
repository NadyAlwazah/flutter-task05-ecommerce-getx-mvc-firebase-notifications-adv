import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/price_extension.dart';

class ProductPriceText extends StatelessWidget {
  const ProductPriceText({super.key, required this.price, required this.color});

  final double price;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '\$${price.wholePart}.',
              style: Styles.textStyle18W900Lato.copyWith(color: color),
            ),
            TextSpan(
              text: price.decimalPart,
              style: Styles.textStyle14W900Lato.copyWith(color: color),
            ),
            TextSpan(
              text: AppStrings.usd,
              style: Styles.textStyle12W900Lato.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
