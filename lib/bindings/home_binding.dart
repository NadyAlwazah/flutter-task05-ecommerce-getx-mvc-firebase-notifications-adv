import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/controllers/categories_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/controllers/favorites_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/datasources/favorites_local_data_source.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_model/cart_local_data_source.dart';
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

    Get.lazyPut<FavoritesLocalDataSource>(
      () => FavoritesLocalDataSource(),
      fenix: true,
    );

    Get.lazyPut<FavoritesController>(
      () => FavoritesController(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<CartLocalDataSource>(
      () => CartLocalDataSource(storageService: Get.find<StorageService>()),
      fenix: true,
    );

    Get.lazyPut<CartController>(
      () =>
          CartController(cartLocalDataSource: Get.find<CartLocalDataSource>()),
      fenix: true,
    );
  }
}
