import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class ProductsController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;

  ProductsController({required this.firestoreServices});

  List<ProductModel> allProducts = [];
  List<ProductModel> products = [];

  String? selectedCategory;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> getProducts() async {
    changeStatus(StatusClass.isLoading);

    final result = await firestoreServices.getCollection<ProductModel>(
      path: FirestorePaths.products,
      builder: (data, documentId) {
        return ProductModel.fromFirestore(data, documentId);
      },
    );

    result.fold(
      (failure) {
        if (failure is NoInternetFailure) {
          changeStatus(StatusClass.noInternet);
          return;
        }

        changeStatus(StatusClass.getAnotherError(message: failure.message));
      },
      (productsData) {
        allProducts = productsData;

        _applyFilter();
        //!
        if (Get.isRegistered<CartController>()) {
          Get.find<CartController>().pruneInvalidItems();
        }

        changeStatus(StatusClass.success);
      },
    );
  }

  void filterByCategory(String? category) {
    selectedCategory = category;
    _applyFilter();
  }

  void _applyFilter() {
    if (selectedCategory == null ||
        selectedCategory == AppStrings.allCategory) {
      products = List<ProductModel>.from(allProducts);
    } else {
      products = allProducts.where((product) {
        return product.category == selectedCategory;
      }).toList();
    }

    update();
  }

  Future<void> deleteProduct(String productId) async {
    final result = await firestoreServices.deleteData(
      path: '${FirestorePaths.products}/$productId',
    );

    result.fold(
      (failure) {
        AppSnackbar.error(failure.message);
      },
      (_) {
        allProducts.removeWhere((product) => product.id == productId);

        _applyFilter();

        AppSnackbar.success('Product deleted successfully');
      },
    );
  }
}
