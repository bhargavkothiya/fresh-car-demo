import 'package:flutter/cupertino.dart';
import 'package:fresh/core/theme/text_theme.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_images.dart';

class CommonValetingCleaningTypeButton extends StatelessWidget {
  final int? index;
  final String? firstIcon;
  final String? secondIcon;
  final double? boxRadius;
  final String? buttonText;
  final VoidCallback? onTap;
  final Color? tabColor;
  final Color? tabBorderColor;

  const CommonValetingCleaningTypeButton({
    this.tabBorderColor,
    this.tabColor,
    this.onTap,
    this.buttonText,
    super.key,
    this.firstIcon,
    this.secondIcon,
    this.boxRadius,
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) => GestureDetector(
            onTap: () => value.setCategoryIndex(index ?? 0),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: value.categoryIndex == index ? AppColors.blueF0 : AppColors.white,
                border: Border.all(color: AppColors.blue36),
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 33, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: value.categoryIndex == index ? AppColors.blueF0 : AppColors.white,
                  ),
                  color: value.categoryIndex == index ? AppColors.blueF0 : AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(firstIcon ?? AppImages.helpIcon, height: 20),
                    if (secondIcon != null) ...[
                      SizedBox(width: 5),
                      Image.asset(secondIcon ?? AppImages.helpIcon, height: 20),
                    ],

                    SizedBox(width: 10),
                    Text(
                      buttonText ?? "Button Text",
                      style: AppTypography.titleSmall.copyWith(
                        color: AppColors.blue4B,
                        fontWeight: FontWeight.w600,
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
