import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/model/notification_item_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/view/widgets/notification_tile.dart';

class NotificationList extends StatelessWidget {
  final List<NotificationItemModel> notifications;
  final Function(String id) onDelete;
  const NotificationList({
    super.key,
    required this.notifications,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.h30,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return NotificationTile(
            notification: notification,
            onDelete: () => onDelete(notification.id!),
          );
        },
      ),
    );
  }
}
