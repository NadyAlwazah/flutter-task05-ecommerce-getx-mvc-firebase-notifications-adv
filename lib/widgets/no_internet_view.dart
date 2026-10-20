import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:lottie/lottie.dart';

class NoInternetView extends StatelessWidget {
  final VoidCallback onRetry;
  final String title;
  final String subtitle;

  const NoInternetView({
    super.key,
    required this.onRetry,
    this.title = 'No Internet Connection',
    this.subtitle = 'Please check your network and try again',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 200.w,
              height: 200.w,
              child: Lottie.asset(
                'assets/lottie/no_internet.json',
                repeat: true,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.wifi_off_rounded,
                    size: 70.sp,
                    color: AppColors.primary,
                  );
                },
              ),
            ),

            AppGap.h12,

            Text(
              title,
              textAlign: TextAlign.center,
              style: Styles.textStyle17W900Lato.copyWith(
                color: AppColors.secondText,
              ),
            ),

            AppGap.h8,

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Styles.textStyle17W900Lato.copyWith(
                fontSize: 13.sp,
                color: AppColors.secondText.withValues(alpha: 0.6),
              ),
            ),

            AppGap.h(28),

            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.refresh_rounded,
                      color: Colors.white,
                      size: 20.sp,
                    ),

                    AppGap.w8,

                    Text(
                      'Retry',
                      style: Styles.textStyle17W900Lato.copyWith(
                        color: Colors.white,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
