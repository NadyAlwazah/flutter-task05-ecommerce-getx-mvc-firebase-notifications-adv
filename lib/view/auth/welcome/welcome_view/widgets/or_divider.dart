import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class OrDivider extends StatelessWidget {
  final String text;

  const OrDivider({super.key, this.text = AppStrings.or});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(width: 22.w, child: const Divider()),
        Padding(
          padding: AppPadding.h12,
          child: Text(
            text,
            style: Styles.textStyle14W900Lato.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(width: 22.w, child: const Divider()),
      ],
    );
  }
}
