import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/failure_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/supabase_storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';

class HomeController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;
  final SupabaseStorageService storageService;
  final PriceSocketController priceSocketController;
  HomeController({
    required this.firestoreServices,
    required this.storageService,
    required this.priceSocketController,
  });

  // Categories
  List<String> categories = [];
  int selectedIndex = 0;

  String? get selectedCategory {
    if (categories.isEmpty) return null;

    final category = categories[selectedIndex];
    return category == AppStrings.allCategory ? null : category;
  }

  // Products
  List<ProductModel> allProducts = [];
  List<ProductModel> products = [];

  @override
  void onInit() {
    super.onInit();

    //! connectWebSocket();
    getHomeData();
  }

  @override
  void onClose() {
    //! _closeSocket();
    super.onClose();
  }

  // Load Data
  Future<void> getHomeData() async {
    changeStatus(StatusClass.isLoading);

    //! livePrices.clear();
    //! lastSocketUpdate.value = null;

    // نبدأ الطلبين معاً (بالتوازي)
    final categoriesFuture = getCategories();
    final productsFuture = getProducts();

    // انتظار نتائج الطلبين
    final categoriesResult = await categoriesFuture;
    final productsResult = await productsFuture;

    // التحقق من وجود فشل في أي من الطلبين
    final failure =
        categoriesResult.fold<Failure?>((f) => f, (_) => null) ??
        productsResult.fold<Failure?>((f) => f, (_) => null);

    if (failure != null) {
      _handleFailure(failure);
      return;
    }

    categories = [
      AppStrings.allCategory,
      ...categoriesResult.getOrElse(() => []),
    ];
    allProducts = productsResult.getOrElse(() => []);

    //! _sendProductIds();
    priceSocketController.subscribe(allProducts.map((e) => e.id));

    selectedIndex = 0;

    _applyFilter();

    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().pruneInvalidItems();
    }

    changeStatus(StatusClass.success);
  }

  Future<Either<Failure, List<String>>> getCategories() {
    return firestoreServices.getDocument<List<String>>(
      path: FirestorePaths.categoriesDocument,
      builder: (data, documentId) {
        return List<String>.from(data[AppConstants.categoriesId] ?? []);
      },
    );
  }

  // لعدم الحاجة الى اي معالجة اضافية await مباشرة بدون Future ارجاع
  Future<Either<Failure, List<ProductModel>>> getProducts() {
    return firestoreServices.getCollection<ProductModel>(
      path: FirestorePaths.products,
      builder: (data, documentId) {
        return ProductModel.fromFirestore(data, documentId);
      },
    );
  }

  void _handleFailure(Failure failure) {
    changeStatus(failure.toStatusClass());
  }

  void changeCategory(int index) {
    selectedIndex = index;
    _applyFilter();
  }

  void _applyFilter() {
    final category = selectedCategory;

    if (category == null) {
      products = List<ProductModel>.from(allProducts);
    } else {
      products = allProducts.where((product) {
        return product.category == category;
      }).toList();
    }

    update();
  }

  Future<void> deleteProduct(ProductModel product) async {
    final result = await firestoreServices.deleteData(
      path: '${FirestorePaths.products}/${product.id}',
    );

    result.fold(
      (failure) {
        AppSnackbar.error(message: failure.message);
      },
      (_) async {
        await storageService.deleteImage(
          bucket: AppConstants.productsBucket,
          path: product.imagePath,
        );
        //! livePrices.remove(product.id);
        priceSocketController.unsubscribe(product.id);

        allProducts.removeWhere((item) => product.id == item.id);

        _applyFilter();

        AppSnackbar.success(message: AppStrings.productDeletedSuccessfully);
      },
    );
  }
}
