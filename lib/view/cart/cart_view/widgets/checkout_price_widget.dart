import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class CheckoutPriceWidget extends StatelessWidget {
  const CheckoutPriceWidget({super.key, required this.price});

  final double price;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 63.w,
      height: 22.h,
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: const Color(0xFF472CB6),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        '\$${price.toStringAsFixed(2)}',
        style: Styles.textStyle14W900Lato.copyWith(
          fontWeight: FontWeight.w400,
          color: const Color(0xFFFCFCFC),
        ),
      ),
    );
  }
}
