import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_keys.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/firebase_exception_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:get/get.dart';

import 'storage_service.dart';

class AuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final StorageService _storage = Get.find<StorageService>();

  User? get currentUser => _auth.currentUser;

  bool get isLoggedIn => currentUser != null;

  String? get cachedToken => _storage.read<String>(AppKeys.kAccessToken);

  bool get rememberMe => _storage.read<bool>(AppKeys.kRememberMe) ?? false;

  Future<Either<Failure, UserCredential>> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _storage.write(AppKeys.kRememberMe, rememberMe);

      await _saveToken();

      return Right(credential);
    } on FirebaseAuthException catch (e) {
      return Left(e.toFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Future<Either<Failure, UserCredential>> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _saveToken();

      return Right(credential);
    } on FirebaseAuthException catch (e) {
      return Left(e.toFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Future<void> _saveToken() async {
    final token = await _auth.currentUser?.getIdToken();

    if (token != null) {
      await _storage.write(AppKeys.kAccessToken, token);
    }
  }

  Future<Either<Failure, String?>> refreshToken() async {
    try {
      final token = await _auth.currentUser?.getIdToken(true);

      if (token != null) {
        await _storage.write(AppKeys.kAccessToken, token);
      }

      return Right(token);
    } on FirebaseAuthException catch (e) {
      return Left(e.toFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _auth.signOut();

      await _storage.remove(AppKeys.kAccessToken);
      await _storage.remove(AppKeys.kRememberMe);

      return const Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(e.toFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Future<String?> getCurrentUserFcmToken() async {
    final userId = currentUser?.uid;

    if (userId == null) return null;

    return getUserFcmToken(userId);
  }

  Future<String?> getUserFcmToken(String userId) async {
    final result = await Get.find<FirestoreServices>().getDocument<String?>(
      path: FirestorePaths.user(userId),
      builder: (data, documentId) {
        return data[AppKeys.kFcmToken];
      },
    );

    return result.fold((failure) => null, (token) => token);
  }
}
