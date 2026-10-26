import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/categories_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_controller/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/profile_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () =>
          ProductsController(firestoreServices: Get.find<FirestoreServices>()),
      fenix: true,
    );

    Get.lazyPut(
      () => CategoriesController(
        firestoreServices: Get.find<FirestoreServices>(),
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => ProfileController(
        firestoreServices: Get.find<FirestoreServices>(),
        authService: Get.find<AuthService>(),
      ),
      fenix: true,
    );

    Get.lazyPut<FavoritesController>(
      () => FavoritesController(
        firestoreServices: Get.find<FirestoreServices>(),
        authService: Get.find<AuthService>(),
      ),
      fenix: true,
    );

    Get.lazyPut<CartController>(
      () => CartController(
        authService: Get.find<AuthService>(),
        firestoreServices: Get.find<FirestoreServices>(),
      ),
      fenix: true,
    );
  }
}
