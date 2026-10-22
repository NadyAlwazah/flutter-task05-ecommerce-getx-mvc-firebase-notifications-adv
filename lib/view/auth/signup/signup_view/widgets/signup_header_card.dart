import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/auth_gradient_container.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/auth_header_decorations.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/signup_view/widgets/signup_header_content.dart';

class SignUpHeaderCard extends StatelessWidget {
  const SignUpHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthGradientContainer(
      heightContainer: 352,
      child: Stack(
        children: [
          AuthHeaderDecorations(
            personTop: 48.57,
            personRight: 30.28,
            personWidth: 93.68180847167969,
            personHeight: 294.4285888671875,
            brushTop: 96,
            brushRight: 36,
            brushWidth: 131,
            brushHeight: 195,
          ),

          SignUpHeaderContent(),
        ],
      ),
    );
  }
}
