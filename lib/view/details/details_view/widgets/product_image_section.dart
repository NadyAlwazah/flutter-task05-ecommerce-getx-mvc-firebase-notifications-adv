import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_svg_icon.dart';
import 'package:get/get.dart';

class ProductImageSection extends StatelessWidget {
  final ProductModel productModel;

  const ProductImageSection({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290.h,
      width: double.infinity,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 25.h),
            child: Center(
              child: CachedNetworkImage(
                imageUrl: productModel.image,
                height: 225.h,
                width: 210.w,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(child: AppLoader()),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
              ),
            ),
          ),

          Positioned(
            top: 50.h,
            left: 5.w,
            child: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
            ),
          ),

          Positioned(
            top: 50.h,
            right: 30.w,
            child: Container(
              width: 46.r,
              height: 46.r,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Center(
                child: GetBuilder<FavoritesController>(
                  builder: (controller) {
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
            ),
          ),
        ],
      ),
    );
  }
}
