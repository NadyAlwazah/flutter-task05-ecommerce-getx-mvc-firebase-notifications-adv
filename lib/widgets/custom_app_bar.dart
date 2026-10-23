import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool centerTitle;
  final bool showLeading;
  final VoidCallback? onTapLeading;
  final List<Widget>? actions;
  final Widget? leadingWidget;
  final Color titleColor;
  const CustomAppBar({
    super.key,
    this.title,
    this.onTapLeading,
    this.actions,
    this.showLeading = false,
    this.centerTitle = false,
    this.leadingWidget,
    this.titleColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,

      elevation: 0,
      // leading
      leading: showLeading
          ? Padding(
              padding: EdgeInsets.only(left: 30.0.w),
              child: GestureDetector(
                onTap: onTapLeading,
                child: const Icon(Icons.arrow_back_rounded),
              ),
            )
          : leadingWidget,

      //title
      title: Text(
        title ?? '',
        style: Styles.textStyle18W900Lato.copyWith(color: titleColor),
      ),
      centerTitle: centerTitle,

      //actions
      actions: actions != null
          ? actions!.map((widget) {
              return Padding(
                padding: const EdgeInsets.only(right: 24.0),
                child: widget,
              );
            }).toList()
          : [],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
