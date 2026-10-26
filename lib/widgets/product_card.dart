import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_svg_icon.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/product_price_text.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  final ProductModel productModel;
  final VoidCallback? onLongPress;

  const ProductCard({super.key, required this.productModel, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      onTap: () {
        Get.toNamed(AppRoutes.kDetails, arguments: productModel);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 208.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.backgroundItem,
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: CachedNetworkImage(
                      imageUrl: productModel.image,
                      fit: BoxFit.contain,
                      placeholder: (context, url) =>
                          const Center(child: AppLoader()),
                      errorWidget: (context, url, error) =>
                          const Center(child: Icon(Icons.error)),
                    ),
                  ),
                ),

                Positioned(
                  top: 26,
                  right: 19,
                  child: GetBuilder<FavoritesController>(
                    builder: (controller) {
                      if (!controller.isFavoritesLoaded) {
                        return AppLoader(color: Colors.red, radius: 12.r);
                      }

                      final isFavorite = controller.isFavorite(productModel.id);

                      final isLoading =
                          controller.loadingFavoriteId == productModel.id;

                      return InkWell(
                        onTap: isLoading
                            ? null
                            : () {
                                controller.toggleFavorite(productModel.id);
                              },
                        child: isLoading
                            ? AppLoader(color: Colors.red, radius: 12.r)
                            : isFavorite
                            ? CustomSvgIcon(
                                asset: AppIcons.favoriteRedSvg,
                                width: 21.r,
                                height: 21.r,
                              )
                            : CustomSvgIcon(
                                asset: AppIcons.favoriteSvg,
                                width: AppSize.icon24,
                                height: AppSize.icon24,
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          AppGap.h18,

          Center(
            child: Text(
              productModel.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Styles.textStyle16W900Lato,
            ),
          ),

          AppGap.h4,

          Center(
            child: ProductPriceText(
              price: productModel.price,
              color: AppColors.secondText,
            ),
          ),
        ],
      ),
    );
  }
}
