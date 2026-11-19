import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/failure_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/checkout/checkout_bottom_sheet.dart';
import 'package:get/get.dart';

class FavoritesController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;
  final AuthService authService;

  FavoritesController({
    required this.firestoreServices,
    required this.authService,
  });

  final Set<String> favoriteIds = {};

  String? loadingFavoriteId;
  bool isFavoritesLoaded = false;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    changeStatus(StatusClass.isLoading);

    isFavoritesLoaded = false;

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      changeStatus(
        StatusClass.getAnotherError(message: 'User not authenticated'),
      );
      return;
    }

    final result = await firestoreServices.getCollection<String>(
      path: FirestorePaths.favorites(uid),
      builder: (_, documentId) => documentId,
    );

    result.fold(
      (failure) {
        changeStatus(failure.toStatusClass());

        isFavoritesLoaded = true;
        update();
      },
      (ids) {
        favoriteIds
          ..clear()
          ..addAll(ids);

        isFavoritesLoaded = true;

        changeStatus(StatusClass.success);
      },
    );
  }

  Future<void> toggleFavorite(String productId) async {
    final uid = authService.currentUser?.uid;

    if (uid == null) {
      changeStatus(
        StatusClass.getAnotherError(message: 'User not authenticated'),
      );
      return;
    }

    loadingFavoriteId = productId;
    update();

    if (favoriteIds.contains(productId)) {
      final result = await firestoreServices.deleteData(
        path: FirestorePaths.favorite(uid, productId),
      );

      result.fold(
        (failure) {
          loadingFavoriteId = null;

          changeStatus(failure.toStatusClass());
        },
        (_) {
          favoriteIds.remove(productId);

          loadingFavoriteId = null;

          update();
        },
      );
    } else {
      final result = await firestoreServices.setData(
        path: FirestorePaths.favorite(uid, productId),
        data: {'productId': productId},
      );

      result.fold(
        (failure) {
          loadingFavoriteId = null;

          changeStatus(failure.toStatusClass());
        },
        (_) {
          favoriteIds.add(productId);

          loadingFavoriteId = null;

          update();
        },
      );
    }
  }

  bool isFavorite(String productId) {
    return favoriteIds.contains(productId);
  }

  Future<void> clearFavorites() async {
    final uid = authService.currentUser?.uid;

    if (uid == null) return;

    final ids = favoriteIds.toList();

    for (final productId in ids) {
      await firestoreServices.deleteData(
        path: FirestorePaths.favorite(uid, productId),
      );
    }

    favoriteIds.clear();

    changeStatus(StatusClass.success);
  }

  void addAllFavoritesToCart() {
    final productsController = Get.find<HomeController>();
    final cartController = Get.find<CartController>();

    final favoriteProducts = productsController.allProducts
        .where((product) => favoriteIds.contains(product.id))
        .toList();

    for (final product in favoriteProducts) {
      cartController.addToCart(product.id, size: 'S');
    }

    Get.bottomSheet(
      const CheckoutBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}
