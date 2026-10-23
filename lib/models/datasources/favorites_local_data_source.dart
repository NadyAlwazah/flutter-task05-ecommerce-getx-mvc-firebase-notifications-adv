import 'package:get/get.dart';

import '../../../../core/constants/app_keys.dart';
import '../../../../core/services/storage_service.dart';

class FavoritesLocalDataSource {
  final StorageService _storage = Get.find<StorageService>();

  Future<void> saveFavorites(List<String> ids) async {
    await _storage.write(AppKeys.kFavoriteIds, ids);
  }

  Future<List<String>> loadFavorites() async {
    return _storage.read<List<String>>(AppKeys.kFavoriteIds) ?? [];
  }
}
