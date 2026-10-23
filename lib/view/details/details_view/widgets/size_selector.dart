import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_colors.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';

class SizeSelector extends StatefulWidget {
  final Function(String size)? onSizeSelected;

  const SizeSelector({super.key, this.onSizeSelected});

  @override
  State<SizeSelector> createState() => _SizeSelectorState();
}

class _SizeSelectorState extends State<SizeSelector> {
  final List<String> sizes = ['S', 'M', 'L', 'XL', 'XXL'];

  String selectedSize = 'S';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.selectSize, style: Styles.textStyle10W800Lato),

        AppGap.h(5),

        Row(
          children: sizes.map((size) {
            final bool isSelected = selectedSize == size;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedSize = size;
                });

                widget.onSizeSelected?.call(size);
              },
              child: Container(
                width: 48.r,
                height: 48.r,
                margin: EdgeInsets.only(right: 10.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.backgroundItem,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        size,
                        style: Styles.textStyle14W900Lato.copyWith(
                          fontWeight: FontWeight.w400,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),

                    if (isSelected)
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Icon(
                          Icons.check,
                          size: AppSize.icon18,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
