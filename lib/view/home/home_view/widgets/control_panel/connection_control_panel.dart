import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/websocket_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/formatters/time_formatter.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/socket_status_style.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/control_panel/info_row.dart';
import 'package:get/get.dart';

class ConnectionControlPanel extends GetView<PriceSocketController> {
  const ConnectionControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: AppPadding.all25,
        child: Obx(() {
          final status = controller.status.value;
          final updatedAt = controller.lastUpdate.value;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InfoRow(
                label: AppStrings.status,
                value: status.label,
                color: status.color,
              ),
              const InfoRow(
                label: AppStrings.server,
                value: WebSocketConstants.url,
              ),
              InfoRow(
                label: AppStrings.lastUpdate,
                value: updatedAt == null ? '-' : TimeFormatter.hms(updatedAt),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(AppStrings.autoReconnect),
                value: controller.autoReconnect.value,
                onChanged: controller.setAutoReconnect,
              ),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.isActive
                      ? controller.disconnect
                      : controller.connect,
                  icon: Icon(controller.isActive ? Icons.link_off : Icons.link),
                  label: Text(
                    controller.isActive
                        ? AppStrings.disconnect
                        : AppStrings.connect,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
