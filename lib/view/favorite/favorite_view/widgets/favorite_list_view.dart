import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_view/widgets/favorite_card.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_view/widgets/favorites_empty_state.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:get/get.dart';

class FavoriteListView extends StatelessWidget {
  const FavoriteListView({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FavoritesController>(
      builder: (controller) {
        if (controller.status == StatusClass.isLoading) {
          return const Center(child: AppLoader());
        }

        final favoriteProducts = products
            .where((product) => controller.favoriteIds.contains(product.id))
            .toList();

        if (favoriteProducts.isEmpty) {
          return const FavoritesEmptyState();
        }

        return CustomScrollView(
          slivers: [
            SliverList.builder(
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];

                return Padding(
                  padding: EdgeInsets.only(bottom: 20.h),
                  child: FavoriteCard(productModel: product),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
