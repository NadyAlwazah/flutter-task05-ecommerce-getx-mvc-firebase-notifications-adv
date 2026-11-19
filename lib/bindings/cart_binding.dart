import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:get/get.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartController>(
      () => CartController(
        authService: Get.find<AuthService>(),
        firestoreServices: Get.find<FirestoreServices>(),
      ),
      fenix: true,
    );
  }
}
