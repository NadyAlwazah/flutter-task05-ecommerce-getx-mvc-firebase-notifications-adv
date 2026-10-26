import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_view/widgets/favorite_list_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:get/get.dart';

class FavoriteViewBody extends StatelessWidget {
  const FavoriteViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductsController>(
      builder: (controller) {
        if (controller.status == StatusClass.isLoading) {
          return const Center(child: AppLoader());
        }

        if (controller.status == StatusClass.success) {
          return FavoriteListView(products: controller.allProducts);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
