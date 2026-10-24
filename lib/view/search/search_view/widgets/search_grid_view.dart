import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_controller/product_search_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/product_card.dart';
import 'package:get/get.dart';

class SearchGridView extends StatelessWidget {
  const SearchGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductSearchController>(
      builder: (controller) {
        if (controller.status == StatusClass.isLoading) {
          return const SliverToBoxAdapter(child: AppLoader());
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

        if (controller.status.type == 'anotherError') {
          return SliverFillRemaining(
            child: Center(
              child: Text(controller.status.message ?? AppStrings.unknownError),
            ),
          );
        }

        if (controller.status == StatusClass.success) {
          return SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 21.h),
                  child: Center(
                    child: Text(
                      AppStrings.itemsFound(
                        controller.products.length,
                        controller.query,
                      ),

                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return ProductCard(productModel: controller.products[index]);
                }, childCount: controller.products.length),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.55,
                ),
              ),
            ],
          );
        }

        return const SliverFillRemaining(
          child: Center(child: Text(AppStrings.searchForProducts)),
        );
      },
    );
  }
}
