import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/quantity_selector.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/live_product_price.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
    required this.size,
  });

  final ProductModel product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;
  final String size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 146.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.backgroundItem,
        borderRadius: BorderRadius.circular(7.r),
      ),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Padding(
                padding: EdgeInsets.only(top: 5.0.h),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  width: 70.w,
                  height: 70.h,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const AppLoader(),
                  errorWidget: (context, url, errpr) => const Icon(Icons.error),
                ),
              ),

              AppGap.w16,

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            product.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Styles.textStyle14W900Lato.copyWith(
                              color: AppColors.primary,
                            ),
                          ),

                          AppGap.h8,

                          Text(
                            product.category.toUpperCase(),
                            style: Styles.textStyle10W800Lato.copyWith(
                              color: AppColors.secondText,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            '${AppStrings.size}: $size',

                            style: Styles.textStyle12W500Lato.copyWith(
                              color: Colors.teal,
                            ),
                          ),
                          AppGap.h(22),

                          LiveProductPrice(
                            product: product,
                            color: Colors.black,
                          ),
                          // ProductPriceText(
                          //   price: product.price,
                          //   color: Colors.black,
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              AppGap.w(25),
            ],
          ),
          Positioned(
            top: 0.h,
            right: 0.w,
            child: InkWell(
              onTap: onRemove,
              child: Icon(
                Icons.close,
                size: AppSize.icon18,
                color: Colors.grey,
              ),
            ),
          ),
          Positioned(
            bottom: 0.h,
            right: 0.w,
            child: QuantitySelector(
              quantity: quantity,
              onIncrease: onIncrease,
              onDecrease: onDecrease,
            ),
          ),
        ],
      ),
    );
  }
}
