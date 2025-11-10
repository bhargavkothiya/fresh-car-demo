import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/text_theme.dart';
import '../../../../provider/valeting_booking_provider.dart';

class CategoryHorizontalCard extends StatelessWidget {
  final Size size;

  const CategoryHorizontalCard({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height * 0.095,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(vertical: 8),
        itemCount: 3,
        itemBuilder: (context, index) {
          String image = index == 2 ? AppImages.interiorServiceIcon : AppImages.exteriorServiceIcon;
          String text = index == 2 ? "Exterior" : "Interior";
          return Consumer<ValetingBookingProvider>(
            builder:
                (context, value, child) => GestureDetector(
                  onTap: () {
                    value.setCategoryIndex(index);
                    value.setCategoryName();
                    value.setCurrentCar();
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    margin: EdgeInsets.only(right: 7),
                    decoration: BoxDecoration(
                      color: value.categoryIndex == index ? AppColors.blueF0 : AppColors.white,
                      border: Border.all(color: AppColors.blue36),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: Container(
                      //margin: EdgeInsets.only(right: 5),
                      decoration:
                          value.categoryIndex == index
                              ? BoxDecoration(
                                boxShadow: [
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
                                ],
                                border: Border.all(
                                  color:
                                      value.categoryIndex == index
                                          ? AppColors.blueF0
                                          : AppColors.white,
                                ),
                                color:
                                    value.categoryIndex == index
                                        ? AppColors.blueF0
                                        : AppColors.white,
                                borderRadius: BorderRadius.all(Radius.circular(14)),
                              )
                              : null,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (index == 0) ...[
                              Image.asset(AppImages.interiorServiceIcon, height: 24, width: 24),
                              SizedBox(width: 8),
                            ],
                            Image.asset(image, height: 24, width: 24),
                            SizedBox(width: 16),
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
                    ),
                  ),
                ),
          );
        },
      ),
    );
  }
}
