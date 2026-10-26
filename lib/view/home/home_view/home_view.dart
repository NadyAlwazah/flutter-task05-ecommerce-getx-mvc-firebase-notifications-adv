import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/products_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/add_product_floating_button.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/drawer/custom_drawer.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/home_app_bar.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/home_view_body.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: HomeAppBar(
        onMenuTap: () {
          scaffoldKey.currentState?.openEndDrawer();
        },
      ),
      endDrawer: const CustomDrawer(),
      body: const HomeViewBody(),
      floatingActionButton: AddProductFloatingButton(
        onPressed: () async {
          final result = await Get.toNamed(AppRoutes.kAddProduct);

          if (result == true) {
            Get.find<ProductsController>().getProducts();
          }
        },
      ),
    );
  }
}
