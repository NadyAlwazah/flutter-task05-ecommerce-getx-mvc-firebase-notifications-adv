import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/image_picker/option_tile.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerBottomSheet extends StatelessWidget {
  final ValueChanged<ImageSource> onSelected;
  final String title;
  final String subtitle;

  const ImagePickerBottomSheet({
    super.key,
    required this.onSelected,
    this.title = AppStrings.uploadImage,
    this.subtitle = AppStrings.chooseHowYouWantToAddYourImage,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Material(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(AppSize.radius15),
                ),
              ),

              AppGap.h(20),

              Text(title, style: Styles.textStyle24W900Lato),

              AppGap.h8,

              Text(
                subtitle,
                style: Styles.textStyle14W900Lato.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),

              AppGap.h24,

              OptionTile(
                icon: Icons.camera_alt_rounded,
                title: AppStrings.takeAPhoto,
                subtitle: AppStrings.useYourCamera,
                color: Get.theme.colorScheme.primary,
                onTap: () {
                  Get.back();
                  onSelected(ImageSource.camera);
                },
              ),

              AppGap.h12,

              OptionTile(
                icon: Icons.photo_library_rounded,
                title: AppStrings.chooseFromGallery,
                subtitle: AppStrings.pickAnExistingPhoto,
                color: Colors.orange,
                onTap: () {
                  Get.back();
                  onSelected(ImageSource.gallery);
                },
              ),

              AppGap.h16,

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Get.back(),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    AppStrings.cancel,
                    style: Styles.textStyle16W900Lato.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
