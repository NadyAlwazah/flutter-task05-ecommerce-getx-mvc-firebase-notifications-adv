import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_controller/add_product_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_view/widgets/category_dropdown_shimmer.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:get/get.dart';

class CategoryDropdown extends StatelessWidget {
  const CategoryDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (categoriesController) {
        if (categoriesController.status == StatusClass.isLoading) {
          return const CategoryDropdownShimmer();
        }

        if (categoriesController.status.type == StatusClass.anotherError.type) {
          return Text(
            categoriesController.status.message ?? 'Something went wrong',
          );
        }

        return GetBuilder<AddProductController>(
          builder: (addProductController) {
            return DropdownButtonFormField<String>(
              value: addProductController.selectedCategory,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: AppStrings.category,
              ),
              items: categoriesController.categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: SizedBox(
                    width: 200,
                    child: Text(
                      category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              }).toList(),
              onChanged: addProductController.changeCategory,
            );
          },
        );
      },
    );
  }
}
