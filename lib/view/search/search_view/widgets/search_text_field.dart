import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_controller/product_search_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_text_form_field.dart';
import 'package:get/get.dart';

class SearchTextField extends StatelessWidget {
  SearchTextField({
    super.key,
    required this.hintText,
    this.onTap,
    this.onTapSuffix,
    this.suffixIcon,
    this.readOnly = false,
  });

  final String hintText;
  final VoidCallback? onTap;
  final VoidCallback? onTapSuffix;
  final Widget? suffixIcon;
  final bool readOnly;

  final ProductSearchController controller =
      Get.find<ProductSearchController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52.h,
      child: CustomTextFormField(
        controller: controller.searchController,
        readOnly: readOnly,
        onChanged: controller.searchProducts,
        hintText: hintText,
        textInputType: TextInputType.text,
        onTap: onTap,
        prefixIcon: Padding(
          padding: EdgeInsets.only(
            left: 18.w,
            right: 18.w,
            top: 17.h,
            bottom: 17.h,
          ),
          child: SvgPicture.asset(
            AppIcons.searchSvg,
            width: AppSize.icon18,
            height: AppSize.icon18,
          ),
        ),
        fillColor: const Color(0xFFF2F3F2),
        suffixIcon: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: onTapSuffix,
          child: Padding(
            padding: const EdgeInsets.only(top: 14, bottom: 14, right: 16),
            child: suffixIcon,
          ),
        ),
        hintStyle: Styles.textStyle14W900Lato.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF7C7C7C),
        ),
        borderRadius: 15,
      ),
    );
  }
}
