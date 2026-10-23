import 'dart:convert';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_model/cart_item_model.dart';

class CartLocalDataSource {
  final StorageService storageService;

  CartLocalDataSource({required this.storageService});

  Future<void> saveCart(List<CartItemModel> items) async {
    final data = items.map((item) => item.toJson()).toList();

    await storageService.write(AppKeys.kMyCart, jsonEncode(data));
  }

  Future<List<CartItemModel>> loadCart() async {
    final data = storageService.read<String>(AppKeys.kMyCart);

    if (data == null || data.isEmpty) {
      return [];
    }

    final decoded = jsonDecode(data) as List;

    return decoded
        .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> clearCart() async {
    await storageService.remove(AppKeys.kMyCart);
  }
}
