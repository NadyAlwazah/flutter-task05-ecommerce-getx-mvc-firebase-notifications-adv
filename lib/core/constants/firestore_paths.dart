class FirestorePaths {
  FirestorePaths._();

  static String user(String userId) => "users/$userId";
  static String users() => "users";

  static const String categoriesDocument = "categories/Array_of_References";

  static const String products = "products";

  static String favorite(String userId, String productId) =>
      'users/$userId/favorites/$productId';

  static String favorites(String userId) => 'users/$userId/favorites';

  static String cart(String userId) => 'users/$userId/cart';

  static String cartItem(String userId, String productId) =>
      'users/$userId/cart/$productId';

  // Notifications
  static String notifications(String userId) => 'users/$userId/notifications';

  static String notification(String userId, String notificationId) =>
      'users/$userId/notifications/$notificationId';
}
