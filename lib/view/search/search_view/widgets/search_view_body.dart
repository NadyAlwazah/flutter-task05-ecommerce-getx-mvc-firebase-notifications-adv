import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_padding.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_view/widgets/search_grid_view.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/search/search_view/widgets/search_text_field.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.h30,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SearchTextField(hintText: AppStrings.hintSearch),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          const SearchGridView(),
        ],
      ),
    );
  }
}
