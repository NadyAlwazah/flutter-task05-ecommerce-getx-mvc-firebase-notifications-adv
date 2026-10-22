// import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
// import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/shared_preferences_helper.dart';
// import 'package:get/get.dart';

// class AuthService extends GetxService {
//   Future<void> saveTokens({
//     required String accessToken,
//     required String refreshToken,
//   }) async {
//     await SharedPreferencesHelper.saveString(AppKeys.kAccessToken, accessToken);

//     await SharedPreferencesHelper.saveString(
//       AppKeys.kRefreshToken,
//       refreshToken,
//     );
//   }

//   Future<String?> getAccessToken() async {
//     return await SharedPreferencesHelper.getString(AppKeys.kAccessToken);
//   }

//   Future<String?> getRefreshToken() async {
//     return await SharedPreferencesHelper.getString(AppKeys.kRefreshToken);
//   }

//   Future<bool> isLoggedIn() async {
//     final token = await getAccessToken();
//     return token != null && token.isNotEmpty;
//   }

//   Future<void> logout() async {
//     await SharedPreferencesHelper.remove(AppKeys.kAccessToken);

//     await SharedPreferencesHelper.remove(AppKeys.kRefreshToken);
//   }
// }

//!!!!!!!!!!
// import 'package:get/get.dart';

// class AuthService extends GetxService {
//   final _auth = FirebaseAuth.instance;

//   final Rxn<User> currentUser = Rxn<User>();

//   bool get isLoggedIn => currentUser.value != null;

//   @override
//   void onInit() {
//     super.onInit();
//     currentUser.value = _auth.currentUser;
//     currentUser.bindStream(_auth.authStateChanges());
//   }

//   Future<User?> signIn(String email, String password) async {
//     final cred = await _auth.signInWithEmailAndPassword(
//       email: email,
//       password: password,
//     );
//     return cred.user;
//   }

//   Future<User?> register(String email, String password, {String? name}) async {
//     final cred = await _auth.createUserWithEmailAndPassword(
//       email: email,
//       password: password,
//     );
//     if (name != null) await cred.user?.updateDisplayName(name);
//     return cred.user;
//   }

//   Future<void> resetPassword(String email) =>
//       _auth.sendPasswordResetEmail(email: email);

//   Future<void> signOut() => _auth.signOut();
// }
//!!!!!1
// !لكن ملاحظة مهمة: إذا كنت تستخدم Firebase فقط فلا تحتاج غالبًا إلى تخزين الـ Token يدويًا
//!، لأن Firebase يحافظ على جلسة المستخدم تلقائيًا ويمكنك في أي وقت الحصول على التوكن
//! final token =await FirebaseAuth.instance.currentUser?.getIdToken();

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:get/get.dart';

import 'storage_service.dart';

class AuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final StorageService _storage = Get.find<StorageService>();

  // static const String tokenKey = 'token';

  User? get currentUser => _auth.currentUser;

  bool get isLoggedIn => currentUser != null;

  String? get cachedToken => _storage.read<String>(AppKeys.kAccessToken);

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _saveToken();

    return credential;
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _saveToken();

    return credential;
  }

  Future<void> _saveToken() async {
    final token = await _auth.currentUser?.getIdToken();

    if (token != null) {
      await _storage.write(AppKeys.kAccessToken, token);
    }
  }

  Future<String?> refreshToken() async {
    final token = await _auth.currentUser?.getIdToken(true);

    if (token != null) {
      await _storage.write(AppKeys.kAccessToken, token);
    }

    return token;
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await _storage.remove(AppKeys.kAccessToken);
  }
}
