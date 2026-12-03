import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_controller/add_product_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

import 'add_product_form.dart';
import 'category_dropdown.dart';

class AddProductViewBody extends StatelessWidget {
  const AddProductViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductController>(
      builder: (controller) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  AddProductForm(
                    titleController: controller.titleController,
                    descriptionController: controller.descriptionController,
                    priceController: controller.priceController,
                    onPickImage: controller.showImagePicker,
                    imageProduct: controller.imageProduct,
                  ),

                  const SizedBox(height: 16),

                  const CategoryDropdown(),

                  const SizedBox(height: 32),

                  CustomButton(
                    text: AppStrings.addProduct,
                    textColor: Colors.white,
                    isLoading: controller.status == StatusClass.isLoading,
                    onPressed: controller.status == StatusClass.isLoading
                        ? null
                        : controller.addProduct,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
