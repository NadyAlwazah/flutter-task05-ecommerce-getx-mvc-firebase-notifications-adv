import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/auth_gradient_container.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/auth_header_decorations.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/login_header_content.dart';

class LoginHeaderCard extends StatelessWidget {
  const LoginHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthGradientContainer(
      heightContainer: 434,
      child: Stack(
        children: [
          AuthHeaderDecorations(
            personTop: 38.57,
            personRight: 30.32,
            personWidth: 121.68,
            personHeight: 382.43,
            brushTop: 100,
            brushRight: 38,
            brushWidth: 186,
            brushHeight: 278,
          ),

          LoginHeaderContent(),
        ],
      ),
    );
  }
}
