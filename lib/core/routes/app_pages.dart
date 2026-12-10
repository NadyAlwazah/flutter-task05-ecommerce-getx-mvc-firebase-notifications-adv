import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/cart_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/favorite_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/bindings/home_binding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_manager.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/notification_service/notification_sender_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/security/native_security_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/supabase_storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/data/account_draft_dao.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/welcome/welcome_view/welcome_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/view/notification_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/payment/payment_controller/payment_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/payment/payment_view/payment_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_controller/add_product_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_product/add_product_view/add_product_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_controller/login_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/login_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_controller/signup_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_view/signup_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/cart_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_controller/product_details_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/details_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/favorite/favorite_view/favorite_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/home_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/order_status/order_failed_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/order_status/order_success_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_controller/product_search_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_view/search_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/splash/splash_controller/splash_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/splash/splash_view/splash_view.dart';
import 'package:get/get.dart';

class AppPages {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(
      name: AppRoutes.kSplash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SplashController(authService: Get.find<AuthService>()),
        );
      }),
    ),

    GetPage(name: AppRoutes.kWelcome, page: () => const WelcomeView()),

    GetPage(
      name: AppRoutes.kSignup,
      page: () => const SignupView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AccountDraftDao>(() => AccountDraftDao());
        Get.lazyPut<SupabaseStorageService>(
          () => SupabaseStorageService(),
          fenix: true,
        );
        Get.lazyPut(
          () => SignupController(
            authService: Get.find<AuthService>(),
            firestore: Get.find<FirestoreServices>(),
            draftDao: Get.find<AccountDraftDao>(),
            storageService: Get.find<SupabaseStorageService>(),
          ),
        );
      }),
    ),

    GetPage(
      name: AppRoutes.kLogin,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => LoginController(
            authService: Get.find<AuthService>(),
            notificationManager: Get.find<NotificationManager>(),
          ),
        );
      }),
    ),

    GetPage(
      name: AppRoutes.kHome,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: AppRoutes.kAddProduct,
      page: () => const AddProductView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SupabaseStorageService>(
          () => SupabaseStorageService(),
          fenix: true,
        );
        Get.lazyPut<AddProductController>(
          () => AddProductController(
            firestoreServices: Get.find<FirestoreServices>(),
            storageService: Get.find<SupabaseStorageService>(),
          ),
        );
      }),
    ),

    GetPage(
      name: AppRoutes.kSearch,
      page: () => const SearchView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProductSearchController>(() => ProductSearchController());
      }),
    ),

    GetPage(
      name: AppRoutes.kDetails,
      page: () => DetailsView(productModel: Get.arguments),
      binding: BindingsBuilder(() {
        //! Registered in both Home and Details because Details can be opened directly from notifications.
        CartBinding().dependencies();
        FavoritesBinding().dependencies();
        Get.lazyPut<ProductDetailsController>(() => ProductDetailsController());
      }),
    ),

    GetPage(
      name: AppRoutes.kCart,
      page: () => const CartView(),
      //! Registered in both Home and Details because Details can be opened directly from notifications.
      binding: CartBinding(),
    ),

    GetPage(
      name: AppRoutes.kPayment,
      page: () => const PaymentView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NativeSecurityService());
        Get.lazyPut(
          () => PaymentController(
            notificationSenderServices: Get.find<NotificationSenderServices>(),
            nativeSecurityService: Get.find<NativeSecurityService>(),
          ),
        );
      }),
    ),

    GetPage(
      name: AppRoutes.kOrderSuccess,
      page: () => const OrderSuccessView(),
    ),
    GetPage(name: AppRoutes.kOrderFailed, page: () => const OrderFailedView()),
    GetPage(
      name: AppRoutes.kFavorites,
      page: () => const FavoriteView(),
      //! Registered in both Home and Details because Details can be opened directly from notifications.
      binding: FavoritesBinding(),
    ),

    GetPage(
      name: AppRoutes.kNotifications,
      page: () => const NotificationView(),
    ),
  ];
}
