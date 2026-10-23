import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_controller/login_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/donot_have_an_account_widget.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/forgot_password_text.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/login_form_fields.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/login_header_card.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/remember_me.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        return ModalProgressHUD(
          inAsyncCall: controller.status == StatusClass.isLoading,
          color: Colors.black,
          opacity: 0.3,
          progressIndicator: const AppLoader(),

          child: SingleChildScrollView(
            child: Column(
              children: [
                const LoginHeaderCard(),

                AppGap.h(40),

                Form(
                  key: controller.formKey,
                  child: LoginFormFields(
                    emailController: controller.emailController,
                    passwordController: controller.passwordController,
                  ),
                ),

                AppGap.h16,

                Padding(
                  padding: AppPadding.h45,
                  child: Row(
                    children: [
                      RememberMe(onChanged: controller.changeRememberMe),
                      const Spacer(),
                      const ForgotPasswordText(),
                    ],
                  ),
                ),

                AppGap.h(13),

                Padding(
                  padding: AppPadding.h45,
                  child: CustomButton(
                    text: AppStrings.login.toUpperCase(),
                    onPressed: controller.login,
                    radius: AppSize.radius56,
                    textColor: Colors.white,
                  ),
                ),

                AppGap.h(17),

                const DonotHaveAnAccountWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}
