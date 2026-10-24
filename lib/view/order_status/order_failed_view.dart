import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/order_status/widgets/order_failed_view_body.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_app_bar.dart';
import 'package:get/get.dart';

class OrderFailedView extends StatelessWidget {
  const OrderFailedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showLeading: true, onTapLeading: () => Get.back()),
      body: const OrderFailedViewBody(),
    );
  }
}
