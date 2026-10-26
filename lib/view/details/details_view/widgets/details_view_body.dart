import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_gap.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_icons.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_size.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/product_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_controller/product_details_controller.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/details_content_container.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/product_description.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/product_image_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/product_info_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/quantity_and_share_section.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/details/details_view/widgets/size_selector.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/custom_button.dart';
import 'package:get/get.dart';

class DetailsViewBody extends StatelessWidget {
  const DetailsViewBody({super.key, required this.productModel});
  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProductImageSection(productModel: productModel),

        Expanded(
          child: DetailsContentContainer(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductInfoSection(productModel: productModel),

                        AppGap.h18,

                        const QuantityAndShareSection(),

                        AppGap.h(26),

                        ProductDescription(
                          description: productModel.description,
                        ),

                        AppGap.h(30),

                        const SizeSelector(),

                        AppGap.h(20),
                      ],
                    ),
                  ),
                ),

                CustomButton(
                  icon: SvgPicture.asset(
                    AppIcons.cartSvg,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  text: AppStrings.addToCart,
                  textColor: Colors.white,
                  radius: AppSize.radius56,
                  // onPressed: () {
                  //   final detailsController =
                  //       Get.find<ProductDetailsController>();
                  //   Get.find<CartController>().addToCart(
                  //     productModel.id,
                  //     quantity: detailsController.quantity,
                  //   );
                  //   detailsController.resetQuantity();
                  // },
                  onPressed: () {
                    Get.find<ProductDetailsController>().addProductToCart(
                      productModel.id,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
