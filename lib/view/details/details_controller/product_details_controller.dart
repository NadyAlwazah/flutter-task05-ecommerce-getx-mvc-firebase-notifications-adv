import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  int quantity = 1;
  String selectedSize = 'S';

  void incrementQuantity() {
    quantity++;
    update();
  }

  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
      update();
    }
  }

  void addProductToCart(String productId) {
    Get.find<CartController>().addToCart(
      productId,
      size: selectedSize,
      quantity: quantity,
    );

    resetQuantity();
  }

  void resetQuantity() {
    quantity = 1;
    update();
  }

  void changeSize(String size) {
    selectedSize = size;
    update();
  }
}
