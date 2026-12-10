import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/failure_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_model/cart_item_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/home_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class CartController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;
  final AuthService authService;

  CartController({required this.firestoreServices, required this.authService});

  final List<CartItemModel> cartItems = [];

  bool isCartLoaded = false;

  String? loadingCartProductId;

  String? updatingQuantityItemId;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    changeStatus(StatusClass.isLoading);

    isCartLoaded = false;

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      isCartLoaded = true;

      changeStatus(
        StatusClass.getAnotherError(message: 'User not authenticated'),
      );

      return;
    }

    final result = await firestoreServices.getCollection<CartItemModel>(
      path: FirestorePaths.cart(uid),
      builder: (data, documentId) {
        return CartItemModel.fromJson(data);
      },
    );

    result.fold(
      (failure) {
        isCartLoaded = true;

        changeStatus(failure.toStatusClass());
      },
      (items) {
        cartItems
          ..clear()
          ..addAll(items);

        isCartLoaded = true;

        changeStatus(StatusClass.success);
      },
    );
  }

  Future<void> pruneInvalidItems() async {
    final products = Get.find<HomeController>().allProducts;

    if (products.isEmpty) return;

    final uid = authService.currentUser?.uid;

    if (uid == null) return;

    final before = cartItems.length;

    cartItems.removeWhere(
      (item) => !products.any((product) => product.id == item.productId),
    );

    if (cartItems.length != before) {
      for (final item in cartItems) {
        await firestoreServices.setData(
          path: FirestorePaths.cartItem(uid, '${item.productId}_${item.size}'),
          data: item.toJson(),
        );
      }
    }

    update();
  }

  Future<void> addToCart(
    String productId, {
    required String size,
    int quantity = 1,
  }) async {
    loadingCartProductId = productId;
    update();

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      loadingCartProductId = null;
      update();
      return;
    }

    final index = cartItems.indexWhere(
      (item) => item.productId == productId && item.size == size,
    );

    final newQuantity = index != -1
        ? cartItems[index].quantity + quantity
        : quantity;

    final cartItem = CartItemModel(
      productId: productId,
      size: size,
      quantity: newQuantity,
    );

    final result = await firestoreServices.setData(
      path: FirestorePaths.cartItem(uid, '${productId}_$size'),
      data: cartItem.toJson(),
    );

    result.fold(
      (failure) {
        loadingCartProductId = null;

        AppSnackbar.error(message: failure.message);

        update();
      },
      (_) {
        final isAlreadyInCart = index != -1;

        if (isAlreadyInCart) {
          cartItems[index].quantity = newQuantity;
        } else {
          cartItems.add(
            CartItemModel(productId: productId, size: size, quantity: quantity),
          );
        }

        loadingCartProductId = null;

        AppSnackbar.success(
          message: isAlreadyInCart
              ? AppStrings.productQuantityUpdated
              : AppStrings.productAddedToCart,
        );

        update();
      },
    );
  }

  Future<void> removeFromCart(String productId, String size) async {
    final uid = authService.currentUser?.uid;

    if (uid == null) return;

    final result = await firestoreServices.deleteData(
      path: FirestorePaths.cartItem(uid, '${productId}_$size'),
    );

    result.fold(
      (failure) {
        AppSnackbar.error(message: failure.message);
      },
      (_) {
        cartItems.removeWhere(
          (item) => item.productId == productId && item.size == size,
        );

        AppSnackbar.success(message: AppStrings.productRemovedFromCart);

        update();
      },
    );
  }

  Future<void> increaseQuantity(String productId, String size) async {
    final itemId = '${productId}_$size';

    if (updatingQuantityItemId == itemId) return;

    updatingQuantityItemId = itemId;

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      updatingQuantityItemId = null;
      return;
    }

    final item = cartItems.firstWhere(
      (item) => item.productId == productId && item.size == size,
    );

    final cartItem = CartItemModel(
      productId: productId,
      size: size,
      quantity: item.quantity + 1,
    );

    final result = await firestoreServices.setData(
      path: FirestorePaths.cartItem(uid, '${productId}_$size'),
      data: cartItem.toJson(),
    );

    result.fold(
      (failure) {
        updatingQuantityItemId = null;

        changeStatus(failure.toStatusClass());
      },
      (_) {
        item.quantity++;

        updatingQuantityItemId = null;

        update();
      },
    );
  }

  Future<void> decreaseQuantity(String productId, String size) async {
    final itemId = '${productId}_$size';

    if (updatingQuantityItemId == itemId) return;

    updatingQuantityItemId = itemId;

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      updatingQuantityItemId = null;
      return;
    }

    final item = cartItems.firstWhere(
      (item) => item.productId == productId && item.size == size,
    );

    if (item.quantity <= 1) {
      updatingQuantityItemId = null;

      await removeFromCart(productId, size);

      return;
    }

    final cartItem = CartItemModel(
      productId: productId,
      size: size,
      quantity: item.quantity - 1,
    );

    final result = await firestoreServices.setData(
      path: FirestorePaths.cartItem(uid, '${productId}_$size'),
      data: cartItem.toJson(),
    );

    result.fold(
      (failure) {
        updatingQuantityItemId = null;

        changeStatus(failure.toStatusClass());
      },
      (_) {
        item.quantity--;

        updatingQuantityItemId = null;

        update();
      },
    );
  }

  bool isInCart(String productId, String size) {
    return cartItems.any(
      (item) => item.productId == productId && item.size == size,
    );
  }

  int getQuantity(String productId, String size) {
    final index = cartItems.indexWhere(
      (item) => item.productId == productId && item.size == size,
    );

    if (index == -1) return 0;

    return cartItems[index].quantity;
  }

  Future<void> clearCart() async {
    final uid = authService.currentUser?.uid;

    if (uid == null) return;

    final items = List<CartItemModel>.from(cartItems);

    for (final item in items) {
      await firestoreServices.deleteData(
        path: FirestorePaths.cartItem(uid, '${item.productId}_${item.size}'),
      );
    }

    cartItems.clear();

    update();
  }

  // double get totalPrice {
  //   final productsController = Get.find<HomeController>();

  //   return cartItems.fold<double>(0, (sum, cartItem) {
  //     final product = productsController.allProducts.firstWhereOrNull(
  //       (product) => product.id == cartItem.productId,
  //     );

  //     return product == null ? sum : sum + (product.price * cartItem.quantity);
  //   });
  // }

  double get totalPrice {
    final productsController = Get.find<HomeController>();
    final priceSocket = Get.find<PriceSocketController>();

    return cartItems.fold<double>(0, (sum, cartItem) {
      final product = productsController.allProducts.firstWhereOrNull(
        (product) => product.id == cartItem.productId,
      );

      if (product == null) return sum;

      final livePrice = priceSocket.priceOf(product.id, product.price);
      return sum + (livePrice * cartItem.quantity);
    });
  }

  int get totalItemsCount {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  ProductModel? getCartProduct(CartItemModel cartItem) {
    return Get.find<HomeController>().allProducts.firstWhereOrNull(
      (product) => product.id == cartItem.productId,
    );
  }
}
