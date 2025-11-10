import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart' show AppImages;
import 'package:fresh/core/theme/text_theme.dart' show AppTypography;
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:provider/provider.dart';

class RadioButton extends StatelessWidget {
  final Size size;
  final int index;
  final String? text;
  final List<int> selectedIndexes;
  final void Function(int index) onToggle;
  final List<int> popularIndexes;

  const RadioButton({
    super.key,
    this.text,
    required this.size,
    required this.index,
    required this.selectedIndexes,
    required this.onToggle,
    this.popularIndexes = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedIndexes.contains(index);
    final isPopular = popularIndexes.contains(index); // DYNAMIC

    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) => GestureDetector(
            onTap: () {
              onToggle(index);
              value.setCurrentCar();
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 8),
              height: size.height * 0.0947,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: !isSelected ? AppColors.greyEA : Color(0xffCCFBEF)),
              ),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(8),
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: AppColors.skyBlueF0,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Image.asset(AppImages.rocketIcon),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            text ?? "text",
                            style: AppTypography.labelLarge.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.black34,
                            ),
                          ),
                          if (isPopular) // Only show if it's popular
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              height: 24,
                              width: 72,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(50)),
                                color: AppColors.skyBlueF0,
                              ),
                              child: Center(
                                child: Text(
                                  "Popular",
                                  style: AppTypography.labelLarge.copyWith(
                                    fontFamily: "Inter",
                                    color: const Color(0xff4B8FBE),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const Text("\$10"),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.blue00 : AppColors.white,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: isSelected ? AppColors.blue00 : AppColors.greyDO),
                    ),
                    child:
                        isSelected
                            ? const Icon(Icons.check_rounded, size: 15, color: Colors.white)
                            : null,
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
