import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/control_panel/connection_control_panel.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/extensions/socket_status_style.dart';
import 'package:get/get.dart';

class ConnectionStatusIcon extends GetView<PriceSocketController> {
  const ConnectionStatusIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.status.value;

      return GestureDetector(
        onTap: () => Get.bottomSheet(
          const ConnectionControlPanel(),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        child: Tooltip(
          message: status.label,
          child: Icon(Icons.wifi, color: status.color, size: AppSize.icon18),
        ),
      );
    });
  }
}
