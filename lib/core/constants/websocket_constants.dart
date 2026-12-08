abstract class WebSocketConstants {
  static const String url = String.fromEnvironment(
    'WS_URL',
    defaultValue: 'ws://192.168.1.7:8080',
  );

  static const Duration connectTimeout = Duration(seconds: 5);

  static const Duration silenceTimeout = Duration(seconds: 12);

  static const int maxReconnectDelaySeconds = 30;

  static const String initProductsType = 'init_products';
  static const String priceUpdateType = 'price_update';
}
