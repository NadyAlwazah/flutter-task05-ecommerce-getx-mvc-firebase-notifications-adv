import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/validators.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/formatters/card_expiry_input_formatter.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/formatters/card_number_input_formatter.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_card/add_card_view/widgets/mastercard_logo.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text_form_field.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/form_label.dart';

class CardInfoForm extends StatelessWidget {
  const CardInfoForm({
    super.key,
    required this.nameController,
    required this.cardNumberController,
    required this.expiryDateController,
    required this.cvcController,
  });
  final TextEditingController nameController;
  final TextEditingController cardNumberController;
  final TextEditingController expiryDateController;
  final TextEditingController cvcController;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FormLabel(text: AppStrings.nameOnCard),
        AppGap.h(13),
        CustomTextFormField(
          controller: nameController,
          hintText: AppStrings.demoCardHolderName,
          textInputType: TextInputType.name,
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.nameOnCard,
          ),
        ),

        AppGap.h(29),

        const FormLabel(text: AppStrings.cardNumber),
        AppGap.h(13),
        CustomTextFormField(
          controller: cardNumberController,
          hintText: AppStrings.demoCardNumber,
          textInputType: TextInputType.number,
          suffixIcon: Padding(
            padding: EdgeInsets.only(top: 18.h),
            child: Transform.scale(scale: 0.7, child: const MastercardLogo()),
          ),
          validator: (value) => Validators.validateRequiredField(
            value,
            fieldName: AppStrings.cardNumber,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(16),
            CardNumberInputFormatter(),
          ],
        ),

        AppGap.h(27),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormLabel(text: AppStrings.expiryDate),
                  AppGap.h(13),
                  CustomTextFormField(
                    controller: expiryDateController,
                    hintText: AppStrings.demoExpiryDate,
                    textInputType: TextInputType.datetime,
                    validator: Validators.validateExpiry,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                      CardExpiryInputFormatter(),
                    ],
                  ),
                ],
              ),
            ),

            AppGap.w(22),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormLabel(text: AppStrings.cvc),
                  AppGap.h(13),
                  CustomTextFormField(
                    controller: cvcController,
                    hintText: AppStrings.demoCvc,
                    textInputType: TextInputType.number,
                    suffixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: SvgPicture.asset(
                        AppIcons.hintCardSvg,
                        width: 36.w,
                        height: 26.h,
                      ),
                    ),
                    validator: (value) => Validators.validateRequiredField(
                      value,
                      fieldName: AppStrings.cvc,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
