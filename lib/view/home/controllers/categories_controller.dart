import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;

  CategoriesController({required this.firestoreServices});

  List<String> categories = [];

  int selectedIndex = 0;

  @override
  void onInit() {
    super.onInit();
    getCategories();
  }

  Future<void> getCategories() async {
    changeStatus(StatusClass.isLoading);

    final result = await firestoreServices.getDocument<List<String>>(
      path: FirestorePaths.categoriesDocument,
      builder: (data, documentId) {
        return List<String>.from(data[AppConstants.categoriesId] ?? []);
      },
    );

    result.fold(
      (failure) {
        // if (failure is NoInternetFailure) {
        //   changeStatus(StatusClass.noInternet);
        //   return;
        // }
        changeStatus(StatusClass.getAnotherError(message: failure.message));
      },
      (categoriesData) {
        categories = [AppStrings.allCategory, ...categoriesData];

        changeStatus(StatusClass.success);
      },
    );
  }

  void changeCategory(int index) {
    selectedIndex = index;
    update();
  }
}
