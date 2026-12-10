import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/controllers/notification_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/view/widgets/empty_notifications.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/view/widgets/notification_list.dart';
import 'package:get/get.dart';

class NotificationViewBody extends GetView<NotificationController> {
  const NotificationViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.notifications.isEmpty) {
        return const EmptyNotifications();
      }

      return NotificationList(
        notifications: controller.notifications,
        onDelete: controller.deleteNotification,
      );
    });
  }
}
