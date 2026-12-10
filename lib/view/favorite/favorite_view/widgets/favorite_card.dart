import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/live_product_price.dart';
import 'package:get/get.dart';

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(productModel.id),
      endActionPane: ActionPane(
        motion: const StretchMotion(),
        extentRatio: 0.20,
        children: [
          SlidableAction(
            onPressed: (_) {
              Get.find<FavoritesController>().toggleFavorite(productModel.id);
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: AppStrings.delete,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ],
      ),
      child: Container(
        height: 124.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.backgroundItem,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CachedNetworkImage(
                  width: 70.w,
                  height: 70.h,
                  imageUrl: productModel.image,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const AppLoader(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
                AppGap.w16,
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productModel.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Styles.textStyle14W900Lato.copyWith(
                                color: AppColors.primary,
                                fontSize: 16.sp,
                              ),
                            ),
                            AppGap.h(6),
                            Text(
                              productModel.category.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Styles.textStyle10W800Lato.copyWith(
                                fontSize: 11.sp,
                                color: AppColors.secondText,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppGap.w(10),

                      LiveProductPrice(
                        product: productModel,
                        color: Colors.black,
                      ),
                      // ProductPriceText(
                      //   price: productModel.price,
                      //   color: Colors.black,
                      // ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: InkWell(
                onTap: () {
                  Get.toNamed(AppRoutes.kDetails, arguments: productModel);
                },
                child: Icon(
                  Icons.arrow_forward,
                  size: 20.r,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
