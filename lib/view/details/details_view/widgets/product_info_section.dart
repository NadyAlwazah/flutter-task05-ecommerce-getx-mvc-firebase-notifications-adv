import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/product_rating_widget.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/live_product_price.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductModel productModel;
  const ProductInfoSection({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(productModel.category, style: Styles.textStyle13W400Lato),
              Text(productModel.title, style: Styles.textStyle24W900Lato),
              AppGap.h(5),
              const ProductRatingWidget(),
            ],
          ),
        ),

        LiveProductPrice(
          product: productModel,
          color: const Color(0xFF010101),
          alignment: CrossAxisAlignment.end,
          showUpdatedAt: true,
        ),
      ],
    );
  }
}
