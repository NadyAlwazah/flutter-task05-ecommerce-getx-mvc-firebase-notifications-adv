import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_view/widgets/add_product_view_body.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_app_bar.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: AppStrings.addProduct, centerTitle: true),
      body: AddProductViewBody(),
    );
  }
}
