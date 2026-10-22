import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class FormLabel extends StatelessWidget {
  final String text;

  const FormLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Styles.textStyle14W900Lato);
  }
}
