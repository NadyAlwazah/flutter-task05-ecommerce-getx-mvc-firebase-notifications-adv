import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/check_internet.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseStorageService extends GetxService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<Either<Failure, String>> uploadImage({
    required File file,
    required String bucket,
    required String path,
  }) async {
    try {
      if (!await checkInternet()) {
        return const Left(NoInternetFailure());
      }

      await _client.storage.from(bucket).upload(path, file);

      final imageUrl = _client.storage.from(bucket).getPublicUrl(path);

      return Right(imageUrl);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Future<void> deleteImage({
    required String bucket,
    required String path,
  }) async {
    try {
      await Supabase.instance.client.storage.from(bucket).remove([path]);
    } catch (e) {
      log('Delete image failed: $e');
    }
  }
}
