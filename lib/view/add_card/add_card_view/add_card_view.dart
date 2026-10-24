import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_card/add_card_view/widgets/add_card_view_body.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_app_bar.dart';
import 'package:get/get.dart';

class AddCardView extends StatelessWidget {
  const AddCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.creditDebitCard,
        titleColor: const Color(0xFF2D0C57),
        centerTitle: true,
        showLeading: true,
        onTapLeading: () => Get.back(),
      ),
      body: const AddCardViewBody(),
    );
  }
}
