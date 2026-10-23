import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/firebase_exception_extension.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/check_internet.dart';
import 'package:get/get.dart';

class FirestoreServices extends GetxService {
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  /// Add & Update Data
  Future<Either<Failure, Unit>> setData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    try {
      log('SET: $path');
      log(data.toString());
      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      await firestore.doc(path).set(data, SetOptions(merge: true));

      return const Right(unit);
    } on FirebaseException catch (e) {
      log(e.toString());
      return Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Get Single Document
  Future<Either<Failure, T>> getDocument<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    try {
      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      final snapshot = await firestore.doc(path).get();
      final data = snapshot.data();

      if (!snapshot.exists || data == null) {
        return const Left(NoDataFailure());
      }

      return Right(builder(data, snapshot.id));
    } on FirebaseException catch (e) {
      log(e.toString());
      return Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Get Single Document If Exists
  /// Right(null) = المستند غير موجود (ليس خطأ).
  Future<Either<Failure, T?>> tryGetDocument<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    try {
      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      final snapshot = await firestore.doc(path).get();
      final data = snapshot.data();

      if (!snapshot.exists || data == null) {
        return Right<Failure, T?>(null);
      }

      return Right<Failure, T?>(builder(data, snapshot.id));
    } on FirebaseException catch (e) {
      log(e.toString());
      return Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Collection Stream
  Stream<Either<Failure, List<T>>> collectionStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async* {
    try {
      if (!await checkInternet()) {
        yield const Left(NoInternetFailure());
      }

      await for (final snapshot in firestore.collection(path).snapshots()) {
        yield Right(
          snapshot.docs.map((doc) => builder(doc.data(), doc.id)).toList(),
        );
      }
    } on FirebaseException catch (e) {
      log(e.toString());
      yield Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      yield Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Delete Data
  Future<Either<Failure, Unit>> deleteData({required String path}) async {
    try {
      log('DELETE: $path');

      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      await firestore.doc(path).delete();

      return const Right(unit);
    } on FirebaseException catch (e) {
      log(e.toString());
      return Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// One Time Request For Collection
  Future<Either<Failure, List<T>>> getCollection<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    try {
      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      final snapshot = await firestore.collection(path).get();

      return Right(
        snapshot.docs.map((doc) => builder(doc.data(), doc.id)).toList(),
      );
    } on FirebaseException catch (e) {
      log(e.toString());
      return Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Single Document Stream
  Stream<Either<Failure, T>> documentStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async* {
    try {
      if (!await checkInternet()) {
        yield const Left(NoInternetFailure());
      }

      await for (final snapshot in firestore.doc(path).snapshots()) {
        final data = snapshot.data();

        if (!snapshot.exists || data == null) {
          yield const Left(NoDataFailure());
        } else {
          yield Right(builder(data, snapshot.id));
        }
      }
    } on FirebaseException catch (e) {
      log(e.toString());
      yield Left(e.toFailure());
    } catch (e) {
      log(e.toString());
      yield Left(UnknownFailure(message: e.toString()));
    }
  }
}
