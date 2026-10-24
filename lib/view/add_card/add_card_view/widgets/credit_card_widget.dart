import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_card/add_card_view/widgets/credit_card_background_circle.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/add_card/add_card_view/widgets/mastercard_logo.dart';

class CreditCardWidget extends StatelessWidget {
  const CreditCardWidget({
    super.key,
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
    this.width = 374,
    this.height = 240,
    this.startColor = const Color(0xFF8164F1),
    this.endColor = const Color(0xFF6A45FF),
  });

  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;

  final double width;
  final double height;

  final Color startColor;
  final Color endColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      height: height.h,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [startColor, endColor],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const CreditCardBackgroundCircle(),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),

              Expanded(
                child: Text(
                  cardNumber,
                  style: Styles.textStyle25W700Lato.copyWith(
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      cardHolderName.toUpperCase(),
                      style: Styles.textStyle18W900Lato.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    expiryDate,
                    style: Styles.textStyle18W900Lato.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(top: 0.h, right: 0.w, child: const MastercardLogo()),
        ],
      ),
    );
  }
}
