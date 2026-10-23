import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_model/cart_item_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_model/cart_local_data_source.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class CartController extends GetxController with StatusMixin {
  final CartLocalDataSource cartLocalDataSource;

  CartController({required this.cartLocalDataSource});

  final List<CartItemModel> cartItems = [];

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    try {
      changeStatus(StatusClass.isLoading);

      final items = await cartLocalDataSource.loadCart();

      cartItems
        ..clear()
        ..addAll(items);

      changeStatus(StatusClass.success);
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  Future<void> pruneInvalidItems() async {
    final products = Get.find<ProductsController>().allProducts;

    if (products.isEmpty) return;

    final before = cartItems.length;

    cartItems.removeWhere(
      (item) => !products.any((product) => product.id == item.productId),
    );

    if (cartItems.length != before) {
      await cartLocalDataSource.saveCart(cartItems);
    }

    update();
  }

  Future<void> addToCart(String productId, {int quantity = 1}) async {
    try {
      final index = cartItems.indexWhere((item) => item.productId == productId);

      if (index != -1) {
        cartItems[index].quantity += quantity;
      } else {
        cartItems.add(CartItemModel(productId: productId, quantity: quantity));
      }

      await cartLocalDataSource.saveCart(cartItems);

      AppSnackbar.success(AppStrings.productAddedToCart);

      update();
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  Future<void> removeFromCart(String productId) async {
    try {
      cartItems.removeWhere((item) => item.productId == productId);

      await cartLocalDataSource.saveCart(cartItems);

      AppSnackbar.success(AppStrings.productRemovedFromCart);

      update();
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));

      AppSnackbar.error(AppStrings.failedToRemoveProduct);
    }
  }

  Future<void> increaseQuantity(String productId) async {
    try {
      final item = cartItems.firstWhere((item) => item.productId == productId);

      item.quantity++;

      await cartLocalDataSource.saveCart(cartItems);

      update();
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  Future<void> decreaseQuantity(String productId) async {
    try {
      final item = cartItems.firstWhere((item) => item.productId == productId);

      if (item.quantity > 1) {
        item.quantity--;
      } else {
        cartItems.remove(item);
      }

      await cartLocalDataSource.saveCart(cartItems);

      update();
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));
    }
  }

  bool isInCart(String productId) {
    return cartItems.any((item) => item.productId == productId);
  }

  int getQuantity(String productId) {
    final index = cartItems.indexWhere((item) => item.productId == productId);

    if (index == -1) return 0;

    return cartItems[index].quantity;
  }

  Future<void> clearCart() async {
    try {
      cartItems.clear();

      await cartLocalDataSource.clearCart();

      AppSnackbar.success(AppStrings.cartCleared);

      update();
    } catch (e) {
      changeStatus(StatusClass.getAnotherError(message: e.toString()));

      AppSnackbar.error(AppStrings.failedToClearCart);
    }
  }

  double get totalPrice {
    final productsController = Get.find<ProductsController>();

    return cartItems.fold<double>(0, (sum, cartItem) {
      final product = productsController.allProducts.firstWhereOrNull(
        (product) => product.id == cartItem.productId,
      );

      if (product == null) {
        return sum;
      }

      return sum + (product.price * cartItem.quantity);
    });
  }

  int get totalItemsCount {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }
}
