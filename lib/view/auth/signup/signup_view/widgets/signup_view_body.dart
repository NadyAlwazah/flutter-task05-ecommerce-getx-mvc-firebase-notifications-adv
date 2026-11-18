import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_controller/signup_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_view/widgets/signup_form_fields.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_view/widgets/signup_header_card.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) {
        return ModalProgressHUD(
          inAsyncCall: controller.status == StatusClass.isLoading,
          color: Colors.black,
          opacity: .3,
          progressIndicator: const AppLoader(),

          child: SingleChildScrollView(
            child: Column(
              children: [
                const SignUpHeaderCard(),
                AppGap.h(42),

                Form(
                  key: controller.formKey,
                  child: SignupFormFields(
                    nameController: controller.nameController,
                    emailController: controller.emailController,
                    passwordController: controller.passwordController,
                    commercialNameController:
                        controller.commercialNameController,
                    commercialAccountController:
                        controller.commercialAccountController,
                    storeLicense: controller.storeLicense,
                    onPickLicense: controller.showLicensePicker,
                  ),
                ),

                AppGap.h24,

                Padding(
                  padding: AppPadding.h45,
                  child: CustomButton(
                    text: AppStrings.register,
                    onPressed: controller.signUp,
                    radius: AppSize.radius56,
                    textColor: Colors.white,
                  ),
                ),

                AppGap.h(17),

                Text(
                  AppStrings.joinAgreement,
                  style: Styles.textStyle12W500Lato.copyWith(
                    color: AppColors.secondText,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                AppGap.h(15),
              ],
            ),
          ),
        );
      },
    );
  }
}
