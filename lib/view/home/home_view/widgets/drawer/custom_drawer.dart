import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/routes/app_routes.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/drawer/drawer_item.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/drawer/drawer_menu_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/drawer/drawer_profile_section.dart';
import 'package:get/get.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 295.w,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: Get.back,
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ),

              const DrawerProfileSection(),

              AppGap.h(49),

              const DrawerMenuSection(),

              const Spacer(),

              DrawerItem(
                icon: Icons.logout,
                title: AppStrings.logOut,
                onTap: () async {
                  final authService = Get.find<AuthService>();

                  await authService.signOut();

                  Get.offAllNamed(AppRoutes.kWelcome);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
