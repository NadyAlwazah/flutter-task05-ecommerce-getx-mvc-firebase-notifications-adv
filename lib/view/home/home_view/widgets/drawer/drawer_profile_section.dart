import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/styles.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/controllers/profile_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/home/home_view/widgets/drawer/drawer_profile_section_shimmer.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_loader.dart';
import 'package:get/state_manager.dart';

class DrawerProfileSection extends StatelessWidget {
  const DrawerProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.v8,
      child: GetBuilder<ProfileController>(
        builder: (controller) {
          if (controller.status == StatusClass.isLoading) {
            return const DrawerProfileSectionShimmer();
          }

          return Row(
            children: [
              CachedNetworkImage(
                imageUrl: controller.avatar,
                imageBuilder: (context, imageProvider) => CircleAvatar(
                  radius: AppSize.radius32,
                  backgroundImage: imageProvider,
                ),
                placeholder: (context, url) => CircleAvatar(
                  radius: AppSize.radius32,
                  child: const AppLoader(),
                ),
                errorWidget: (context, url, error) => CircleAvatar(
                  radius: AppSize.radius32,
                  child: const Icon(Icons.person),
                ),
              ),

              AppGap.w16,

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            controller.name,
                            overflow: TextOverflow.ellipsis,
                            style: Styles.textStyle18W900Lato.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),

                        AppGap.w(14),

                        InkWell(
                          onTap: () {},
                          child: SvgPicture.asset(AppIcons.editSvg),
                        ),
                      ],
                    ),

                    AppGap.h4,

                    Text(
                      controller.email,
                      style: Styles.textStyle14W900Lato.copyWith(
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFFD2D2D2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
