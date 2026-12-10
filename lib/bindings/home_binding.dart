import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/cart_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/favorite_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/supabase_storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/websocket_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/profile_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/controllers/notification_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupabaseStorageService>(
      () => SupabaseStorageService(),
      fenix: true,
    );
    Get.lazyPut<WebSocketService>(() => WebSocketService(), fenix: true);
    Get.lazyPut<PriceSocketController>(
      () =>
          PriceSocketController(webSocketService: Get.find<WebSocketService>()),
      fenix: true,
    );

    Get.lazyPut(
      () => HomeController(
        firestoreServices: Get.find<FirestoreServices>(),
        storageService: Get.find<SupabaseStorageService>(),
        priceSocketController: Get.find<PriceSocketController>(),
      ),
    );

    Get.lazyPut(
      () => ProfileController(
        firestoreServices: Get.find<FirestoreServices>(),
        authService: Get.find<AuthService>(),
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => NotificationController(
        authService: Get.find<AuthService>(),
        firestoreServices: Get.find<FirestoreServices>(),
      ),
    );

    CartBinding().dependencies();
    FavoritesBinding().dependencies();
  }
}
