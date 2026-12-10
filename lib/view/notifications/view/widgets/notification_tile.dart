import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/formatters/time_formatter.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/notifications/model/notification_item_model.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItemModel notification;
  final VoidCallback? onDelete;
  const NotificationTile({
    super.key,
    required this.notification,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(notification.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => onDelete?.call(),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete_outline,
            label: AppStrings.delete,
            borderRadius: BorderRadius.circular(20.r),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: notification.isRead
              ? const Color(0xFFF7F7F7)
              : const Color(0xFFF3F8FF),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: notification.isRead
                ? const Color(0xFFEAEAEA)
                : Colors.black12,
            width: notification.isRead ? 1 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 50.w,
              height: 50.w,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_active_outlined,
                color: Colors.blue,
              ),
            ),

            AppGap.w16,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.title, style: Styles.textStyle16W900Lato),

                  AppGap.h4,

                  Text(
                    notification.body,
                    style: Styles.textStyle13W400Lato.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  AppGap.h8,
                  Text(
                    TimeFormatter.fullDateTime(notification.createdAt),
                    style: Styles.textStyle11W400Lato.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
