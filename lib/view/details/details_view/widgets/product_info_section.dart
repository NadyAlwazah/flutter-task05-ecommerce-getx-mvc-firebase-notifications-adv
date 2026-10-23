import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/product_price_text.dart';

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

              Row(
                children: [
                  ...List.generate(
                    4,
                    (index) => Padding(
                      padding: EdgeInsets.only(right: 3.0.w),
                      child: Icon(
                        Icons.star,
                        color: const Color(0xFFFCDD8D),
                        size: AppSize.icon18,
                      ),
                    ),
                  ),

                  Icon(
                    Icons.star_half,
                    color: const Color(0xFFFCDD8D),
                    size: AppSize.icon18,
                  ),

                  AppGap.w4,

                  Text(
                    '(4.5)',
                    style: Styles.textStyle11W400Lato.copyWith(
                      color: const Color(0xFFC4C4C4),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        ProductPriceText(
          price: productModel.price,
          color: const Color(0xFF010101),
        ),
      ],
    );
  }
}
