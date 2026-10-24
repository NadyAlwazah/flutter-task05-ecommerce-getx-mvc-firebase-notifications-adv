class FirestorePaths {
  static String user(String userId) => "users/$userId";
  static String users() => "users";

  static const String categoriesDocument = "categories/Array_of_References";

  static const String products = "products";

  static String favorite(String userId, String productId) =>
      'users/$userId/favorites/$productId';

  static String favorites(String userId) => 'users/$userId/favorites';
}
