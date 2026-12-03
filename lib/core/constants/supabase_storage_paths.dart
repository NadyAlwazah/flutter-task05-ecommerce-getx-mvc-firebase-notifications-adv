import 'package:path/path.dart' as p;

class SupabaseStoragePaths {
  SupabaseStoragePaths._();

  static String storeLicense(String userId, String filePath) =>
      'licenses/$userId${p.extension(filePath)}';

  static String storeLicenseName(String ext) =>
      'license_${DateTime.now().millisecondsSinceEpoch}$ext';

  static String productImage(String productId, String filePath) =>
      'products/$productId${p.extension(filePath)}';
}
