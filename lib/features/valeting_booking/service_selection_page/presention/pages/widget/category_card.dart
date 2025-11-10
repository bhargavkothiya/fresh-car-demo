import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/text_theme.dart';
import '../../../../valeting_select_page/presentation/pages/category_package_screen.dart';

class CategoryCard extends StatelessWidget {
  final String image;
  final String text;
  final int index;

  const CategoryCard({super.key, required this.index, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) => GestureDetector(
            onTap: () {
              value.setCategoryIndex(index);
              value.setCategoryName();
              value.setCurrentCar();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CategoryPackageScreen(index: index)),
              );
            },
            child: Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color:
                    value.categoryIndex == index
                        ? AppColors.blue36.withValues(alpha: 0.06)
                        : AppColors.white,
                border: Border.all(color: AppColors.blue36),
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow:
                      value.categoryIndex != null && value.categoryIndex == index
                          ? [
                            BoxShadow(
                              offset: Offset(0, 1),
                              blurRadius: 2,
                              color: Color(0xff101828).withValues(alpha: 0.06),
                            ),
                            BoxShadow(
                              offset: Offset(0, 1),
                              blurRadius: 3,
                              color: Color(0xff101828).withValues(alpha: 0.10),
                            ),
                            BoxShadow(
                              spreadRadius: 6,
                              color: Color(0xff0086C9).withValues(alpha: 0.10),
                            ),
                          ]
                          : null,
                  color:
                      value.categoryIndex != null && value.categoryIndex == index
                          ? Color(0xffF5FBFF)
                          : AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (index == 0) ...[
                            Image.asset(AppImages.interiorServiceIcon, height: 24, width: 24),
                            SizedBox(width: 8),
                          ],
                          Image.asset(image, height: 24, width: 24),
                          // SizedBox(width: 16),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            text,
                            style: AppTypography.titleLarge.copyWith(
                              color: AppColors.blue0B,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            index == 0 ? " & Exterior" : "",
                            style: AppTypography.titleLarge.copyWith(
                              color: AppColors.blue0B,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
