import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:fresh/features/widget/common_bottomsheet_row.dart';
import 'package:provider/provider.dart';

import '../core/theme/text_theme.dart';

class CarBottomWidget extends StatelessWidget {
  final Size? size;
  final DraggableScrollableController controller;
  final ValueChanged<double> onSheetSizeChanged;

  const CarBottomWidget({
    super.key,
    required this.controller,
    required this.onSheetSizeChanged,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    controller.addListener(() {
      onSheetSizeChanged(controller.size);
    });
    return DraggableScrollableSheet(
      controller: controller,
      initialChildSize: 0.09,
      minChildSize: 0.09,
      maxChildSize: 0.44,
      builder: (context, scrollController) {
        {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.whiteEC, AppColors.white],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              border: Border.all(color: AppColors.whiteF2),
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
            ),
            child: ListView(
              shrinkWrap: true,
              controller: scrollController,

              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 39, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.greyD9,
                        borderRadius: BorderRadius.circular(13),
                      ),

                      child: SizedBox(),
                    ),
                  ),
                ),
                Consumer<ValetingBookingProvider>(
                  builder:
                      (context, value, child) => Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.directions_car_sharp, color: AppColors.black10, size: 22),
                              SizedBox(width: 10),
                              Text(
                                value.currentCar?.carModel ?? "123",
                                style: TextStyle(
                                  fontFamily: "Nunito",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                  color: AppColors.black10,
                                ),
                              ),
                              Spacer(),
                              if ((value.currentCar?.regNumber?.isNotEmpty ?? false) &&
                                  value.carBottomSheetExtent <= 0.09) ...[
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: Color(0XFFEAECF0)),
                                    color: Colors.transparent,
                                  ),
                                  child: Text(
                                    value.currentCar?.regNumber ?? "ASDK",
                                    style: AppTypography.bodyLarge.copyWith(
                                      color: AppColors.grey34,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(left: 5),
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: Color(0XFFEAECF0)),
                                    color: Colors.transparent,
                                  ),
                                  child: Text(
                                    "Mid",
                                    style: AppTypography.bodyLarge.copyWith(
                                      color: AppColors.grey34,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 16),
                          CommonInfoRow(label: "Reg:", value: value.carRegiNumber),
                          SizedBox(height: 3),
                          CommonInfoRow(label: "Car Size", value: "Mid"),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Divider(color: AppColors.greyEA),
                          ),
                          if (value.currentCar?.carService != null)
                            CommonInfoRow(label: "Service:", value: value.currentCar?.carService),
                          SizedBox(height: 3),
                          if (value.currentCar?.categoryName != null)
                            CommonInfoRow(label: "Type", value: value.currentCar?.categoryName),
                          SizedBox(height: 2),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Divider(color: AppColors.greyEA),
                          ),
                          Row(
                            children: [
                              Text(
                                "Total",
                                style: AppTypography.bodyLarge.copyWith(color: AppColors.black10),
                              ),
                              Spacer(),
                              Text(
                                value.currentCar?.carTotal ?? "55.99",
                                style: AppTypography.titleMedium.copyWith(color: AppColors.blue0B),
                              ),
                            ],
                          ),
                        ],
                      ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
