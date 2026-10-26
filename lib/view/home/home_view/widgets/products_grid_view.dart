import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/product_card_shimmer.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/product_card.dart';
import 'package:get/get.dart';

class ProductsGridView extends StatelessWidget {
  const ProductsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductsController>(
      builder: (controller) {
        if (controller.status == StatusClass.isLoading) {
          return SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => const ProductCardShimmer(),
              childCount: 4,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 20,
              childAspectRatio: 0.55,
            ),
          );
        }

        if (controller.status == StatusClass.noInternet) {
          return const SliverFillRemaining(
            child: Center(child: Text(AppStrings.noInternetConnection)),
          );
        }

        if (controller.status == StatusClass.noData) {
          return const SliverFillRemaining(
            child: Center(child: Text(AppStrings.noDataAvailable)),
          );
        }

        if (controller.status == StatusClass.serverError) {
          return const SliverFillRemaining(
            child: Center(child: Text(AppStrings.serverError)),
          );
        }

        if (controller.products.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text(AppStrings.noProductsInCategory)),
          );
        }

        return SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            final product = controller.products[index];

            return ProductCard(
              productModel: product,
              onLongPress: () {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.warning,
                  animType: AnimType.rightSlide,
                  title: AppStrings.deleteProduct,
                  desc: AppStrings.deleteProductConfirmation,
                  btnCancelText: AppStrings.cancel,
                  btnOkText: AppStrings.delete,
                  btnCancelOnPress: () {},
                  btnOkOnPress: () {
                    controller.deleteProduct(product.id);
                  },
                ).show();
              },
            );
          }, childCount: controller.products.length),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 20,
            childAspectRatio: 0.55,
          ),
        );
      },
    );
  }
}
