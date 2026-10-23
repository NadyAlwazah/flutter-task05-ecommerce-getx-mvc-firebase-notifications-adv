import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  int quantity = 1;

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

  void resetQuantity() {
    quantity = 1;
    update();
  }
}
