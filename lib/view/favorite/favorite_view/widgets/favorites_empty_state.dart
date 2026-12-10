import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';

class FavoritesEmptyState extends StatelessWidget {
  const FavoritesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: AppSize.icon90,
            color: Colors.grey,
          ),
          AppGap.h16,
          Text(
            AppStrings.noFavoriteProductsYet,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
          ),
          AppGap.h8,
          Text(
            AppStrings.addProductsToFavoritesMessage,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
