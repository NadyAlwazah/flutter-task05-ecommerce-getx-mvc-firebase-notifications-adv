import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/categories_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/categories_list_view_shimmer.dart';
import 'package:get/get.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoriesController>(
      builder: (controller) {
        if (controller.status == StatusClass.isLoading) {
          return const CategoriesListViewShimmer();
        }

        if (controller.status == StatusClass.noInternet ||
            controller.status == StatusClass.noData ||
            controller.status == StatusClass.serverError ||
            controller.status.type == "anotherError") {
          return Center(
            child: Text(
              controller.status.message ?? AppStrings.somethingWentWrong,
            ),
          );
        }

        if (controller.status == StatusClass.success) {
          return SizedBox(
            height: 35.h,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 1.h,
                    color: AppColors.backgroundItem,
                  ),
                ),
                ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, _) => SizedBox(width: 44.w),
                  itemBuilder: (context, index) {
                    final isSelected = controller.selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        final category = controller.categories[index];

                        controller.changeCategory(index);

                        Get.find<ProductsController>().filterByCategory(
                          category == AppStrings.allCategory ? null : category,
                        );
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.categories[index],
                            style: Styles.textStyle17W900Lato.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.secondText,
                            ),
                          ),
                          AppGap.h(9),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                            height: 3.h,
                            width: isSelected ? 20.w : 0.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
