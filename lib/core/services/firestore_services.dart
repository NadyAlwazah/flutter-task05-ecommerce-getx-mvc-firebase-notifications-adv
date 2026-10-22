import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class FirestoreServices extends GetxService {
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  /// Add & Update Data
  Future<void> setData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    final reference = firestore.doc(path);

    log('SET: $path');
    log(data.toString());

    await reference.set(data, SetOptions(merge: true));
  }

  /// Get Single Document
  Future<T> getDocument<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    final reference = firestore.doc(path);
    final snapshot = await reference.get();

    return builder(snapshot.data() as Map<String, dynamic>, snapshot.id);
  }

  /// Get Single Document If Exists
  Future<T?> tryGetDocument<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    final reference = firestore.doc(path);
    final snapshot = await reference.get();

    if (!snapshot.exists || snapshot.data() == null) {
      return null;
    }

    return builder(snapshot.data()!, snapshot.id);
  }

  /// Collection Stream
  Stream<List<T>> collectionStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) {
    final query = firestore.collection(path);

    return query.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => builder(doc.data(), doc.id)).toList(),
    );
  }

  /// Delete Data
  Future<void> deleteData({required String path}) async {
    final reference = firestore.doc(path);

    log('DELETE: $path');

    await reference.delete();
  }

  /// One Time Request For Collection
  Future<List<T>> getCollection<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    final query = firestore.collection(path);
    final snapshot = await query.get();

    return snapshot.docs.map((doc) => builder(doc.data(), doc.id)).toList();
  }

  /// Single Document Stream
  Stream<T> documentStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) {
    final reference = firestore.doc(path);

    return reference.snapshots().map(
      (snapshot) =>
          builder(snapshot.data() as Map<String, dynamic>, snapshot.id),
    );
  }
}
