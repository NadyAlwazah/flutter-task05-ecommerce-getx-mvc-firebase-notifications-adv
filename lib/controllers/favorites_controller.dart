import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/datasources/favorites_local_data_source.dart';
import 'package:get/get.dart';

class FavoritesController extends GetxController with StatusMixin {
  FavoritesController({required this.localDataSource});

  final FavoritesLocalDataSource localDataSource;

  final Set<String> favoriteIds = {};

  @override
  void onInit() {
    loadFavorites();
    super.onInit();
  }

  Future<void> loadFavorites() async {
    try {
      changeStatus(StatusClass.isLoading);

      final ids = await localDataSource.loadFavorites();

      favoriteIds
        ..clear()
        ..addAll(ids);

      changeStatus(StatusClass.success);
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  Future<void> toggleFavorite(String productId) async {
    try {
      if (favoriteIds.contains(productId)) {
        favoriteIds.remove(productId);
      } else {
        favoriteIds.add(productId);
      }

      await localDataSource.saveFavorites(favoriteIds.toList());

      changeStatus(StatusClass.success);
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  bool isFavorite(String productId) {
    return favoriteIds.contains(productId);
  }

  Future<void> clearFavorites() async {
    try {
      favoriteIds.clear();

      await localDataSource.saveFavorites([]);

      changeStatus(StatusClass.success);
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }
}
