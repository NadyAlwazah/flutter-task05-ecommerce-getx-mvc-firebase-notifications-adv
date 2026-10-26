import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/categories_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/categories_list_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/home_filter_and_sort_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/products_grid_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/no_internet_view.dart';
import 'package:get/get.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoriesController>(
      builder: (categoriesController) {
        return GetBuilder<ProductsController>(
          builder: (productsController) {
            final bool isNoInternet =
                categoriesController.status == StatusClass.noInternet ||
                productsController.status == StatusClass.noInternet;

            if (isNoInternet) {
              return NoInternetView(
                onRetry: () {
                  categoriesController.getCategories();
                  productsController.getProducts();
                },
              );
            }

            return Padding(
              padding: AppPadding.h30,
              child: const Column(
                children: [
                  SizedBox(height: 10),

                  CategoriesListView(),

                  SizedBox(height: 45),

                  HomeFilterAndSortSection(),

                  SizedBox(height: 31),

                  Expanded(
                    child: CustomScrollView(slivers: [ProductsGridView()]),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
