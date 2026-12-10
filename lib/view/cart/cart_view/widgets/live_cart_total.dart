import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_controller/cart_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/cart/cart_view/widgets/checkout_price_widget.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/price_socket_controller.dart';
import 'package:get/get.dart';

class LiveCartTotal extends StatelessWidget {
  const LiveCartTotal({super.key});

  @override
  Widget build(BuildContext context) {
    final socket = Get.find<PriceSocketController>();

    return GetBuilder<CartController>(
      builder: (cart) {
        return Obx(() {
          socket.lastUpdate.value;
          return CheckoutPriceWidget(price: cart.totalPrice);
        });
      },
    );
  }
}
