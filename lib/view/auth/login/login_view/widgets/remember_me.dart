import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/login/login_view/widgets/custom_check_box.dart';

class RememberMe extends StatefulWidget {
  const RememberMe({super.key, required this.onChanged});
  final ValueChanged<bool> onChanged;

  @override
  State<RememberMe> createState() => _RememberMeState();
}

class _RememberMeState extends State<RememberMe> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomCheckBox(
          sizeContainer: AppSize.icon24,
          sizeIcon: 10.r,
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value;
              widget.onChanged(value);
            });
          },
        ),
        const SizedBox(width: 16),
        Text(
          AppStrings.rememberMe,
          style: Styles.textStyle13W400Lato.copyWith(
            color: const Color(0xFF303030),
          ),
        ),
      ],
    );
  }
}
