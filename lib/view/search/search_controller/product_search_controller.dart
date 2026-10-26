import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:get/get.dart';

class ProductSearchController extends GetxController with StatusMixin {
  final TextEditingController searchController = TextEditingController();

  List<ProductModel> products = [];

  String query = '';

  Future<void> searchProducts(String value) async {
    if (value.trim().isEmpty) {
      products.clear();
      query = '';

      changeStatus(StatusClass.init);

      return;
    }

    query = value.trim();

    changeStatus(StatusClass.isLoading);

    try {
      final allProducts = Get.find<ProductsController>().allProducts;

      final search = query.toLowerCase();

      products = allProducts.where((product) {
        return product.title.toLowerCase().contains(search);
      }).toList();

      if (products.isEmpty) {
        changeStatus(StatusClass.noData);
        return;
      }

      changeStatus(StatusClass.success);
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  void clearSearch() {
    searchController.clear();

    products.clear();

    query = '';

    changeStatus(StatusClass.init);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
