import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/user_model.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController with StatusMixin {
  final FirestoreServices firestoreServices;
  final AuthService authService;

  ProfileController({
    required this.firestoreServices,
    required this.authService,
  });

  UserModel? _user;

  UserModel? get user => _user;

  String get name => _user?.name ?? '';
  String get email => _user?.email ?? '';
  String get avatar => _user?.avatar ?? '';

  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  Future<void> getProfile() async {
    changeStatus(StatusClass.isLoading);

    final uid = authService.currentUser?.uid;

    if (uid == null) {
      changeStatus(
        StatusClass.getAnotherError(message: 'User not authenticated'),
      );
      return;
    }

    final result = await firestoreServices.tryGetDocument<UserModel>(
      path: FirestorePaths.user(uid),
      builder: (data, documentId) {
        return UserModel.fromJson(data);
      },
    );

    result.fold(
      (failure) {
        changeStatus(StatusClass.getAnotherError(message: failure.message));
      },
      (userData) {
        if (userData == null) {
          changeStatus(StatusClass.noData);
          return;
        }

        _user = userData;

        changeStatus(StatusClass.success);
      },
    );
  }
}
