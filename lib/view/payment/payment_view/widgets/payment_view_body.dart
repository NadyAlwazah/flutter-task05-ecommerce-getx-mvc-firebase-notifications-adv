import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/payment/payment_controller/payment_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/payment/payment_view/widgets/card_info_form.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/payment/payment_view/widgets/credit_card_widget.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class PaymentViewBody extends StatelessWidget {
  const PaymentViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: AppPadding.h30,
        child: GetBuilder<PaymentController>(
          builder: (controller) => Form(
            key: controller.formKey,
            child: Column(
              children: [
                CreditCardWidget(
                  cardNumber: controller.cardNumberController.text.isEmpty
                      ? AppStrings.demoCardNumber
                      : controller.cardNumberController.text,
                  cardHolderName: controller.nameController.text.isEmpty
                      ? AppStrings.demoCardHolderName.toUpperCase()
                      : controller.nameController.text.toUpperCase(),
                  expiryDate: controller.expiryDateController.text.isEmpty
                      ? AppStrings.demoCvc
                      : controller.expiryDateController.text,
                ),

                AppGap.h(37),
                InkWell(
                  onTap: controller.showCardPicker,
                  child: SvgPicture.asset(AppIcons.cameraSvg),
                ),
                AppGap.h(35),

                CardInfoForm(
                  nameController: controller.nameController,
                  cardNumberController: controller.cardNumberController,
                  expiryDateController: controller.expiryDateController,
                  cvcController: controller.cvcController,
                ),

                AppGap.h(25),
                CustomButton(
                  onPressed: controller.isCheckingSecurity
                      ? null
                      : controller.confirmOrderAndNotify,
                  isLoading: controller.isCheckingSecurity,
                  radius: AppSize.radius56,
                  text: AppStrings.useThisCard,
                  textColor: Colors.white,
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
