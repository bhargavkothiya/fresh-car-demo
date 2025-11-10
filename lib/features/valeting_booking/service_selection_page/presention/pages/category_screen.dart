import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:fresh/features/valeting_booking/service_selection_page/presention/pages/widget/category_card.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/text_theme.dart';
import '../../../../widget/common_bottom_button.dart';

class CategoryScreen extends StatelessWidget {
  final Size size;

  const CategoryScreen({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          commonTopTitle(),
          SizedBox(
            height: size.height * 0.42,
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: 0),
              itemCount: 3,
              itemBuilder: (context, index) {
                String image =
                    index == 2 ? AppImages.interiorServiceIcon : AppImages.exteriorServiceIcon;
                String text = index == 2 ? "Exterior" : "Interior";
                return Consumer<ValetingBookingProvider>(
                  builder:
                      (context, value, child) =>
                          CategoryCard(index: index, image: image, text: text),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(top: 16),
                child: Text(
                  "See also:",
                  style: AppTypography.bodyLarge.copyWith(color: AppColors.grey10),
                ),
              ),
            ],
          ),
          Row(
            children: [
              CommonBottomButton(buttonText: "Paintwork Repairs"),
              CommonBottomButton(buttonText: "Mechanics"),
            ],
          ),
        ],
      ),
    );
  }

  Padding commonTopTitle() {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "1. Cleaning Type:",
            style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
