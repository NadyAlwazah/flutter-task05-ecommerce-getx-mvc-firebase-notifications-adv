import 'dart:async';
import 'dart:developer';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/model/notification_item_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  NotificationController({
    required this.authService,
    required this.firestoreServices,
  });

  final AuthService authService;
  final FirestoreServices firestoreServices;

  final notifications = <NotificationItemModel>[].obs;

  StreamSubscription? _subscription;

  String get _path =>
      FirestorePaths.notifications(authService.currentUser!.uid);

  bool _isMarking = false;

  @override
  void onInit() {
    super.onInit();
    listenNotifications();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  void listenNotifications() {
    _subscription?.cancel();

    _subscription = firestoreServices
        .collectionStream<NotificationItemModel>(
          path: _path,
          builder: (data, documentId) {
            return NotificationItemModel.fromJson({...data, 'id': documentId});
          },
        )
        .listen((result) {
          result.fold((failure) => log('Notifications error: $failure'), (
            items,
          ) {
            final sorted = [...items]
              ..sort(
                (a, b) => b.createdAt.compareTo(a.createdAt),
              ); // الأحدث أولاً
            notifications.assignAll(sorted);
          });
        });
  }

  Future<void> deleteNotification(String id) async {
    final result = await firestoreServices.deleteData(
      path: FirestorePaths.notification(authService.currentUser!.uid, id),
    );

    result.fold((_) {}, (_) {
      notifications.removeWhere((notification) => notification.id == id);
    });
  }

  Future<void> markAllAsRead() async {
    if (_isMarking) return;

    final unread = notifications
        .where((n) => !n.isRead && n.id != null)
        .toList();
    if (unread.isEmpty) return;

    _isMarking = true;
    try {
      await Future.wait(
        unread.map(
          (n) => firestoreServices.setData(
            path: FirestorePaths.notification(
              authService.currentUser!.uid,
              n.id!,
            ),
            data: {AppConstants.isRead: true},
          ),
        ),
      );
    } finally {
      _isMarking = false;
    }
  }

  int get unreadNotificationsCount =>
      notifications.where((notification) => !notification.isRead).length;
}
