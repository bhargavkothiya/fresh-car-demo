import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/extra_service_page/presentation/pages/extra_service_page.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/text_theme.dart';
import '../../../../../../widget/custom_textButton.dart';
import '../../../../../widget/common_row_detailingScreen.dart';
import '../../../../provider/valeting_booking_provider.dart';

class PackageCard extends StatelessWidget {
  final bool? isFullPackage;
  final String? packageType;
  final Size size;
  final int? index;

  PackageCard({super.key, required this.size, this.index, this.isFullPackage, this.packageType});

  final List<String> detailingItems = [
    "Exterior Wash",
    "Door Shuts",
    "Windows Buffed",
    "Plastics",
    "Tyres",
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) => GestureDetector(
            onTap: () {
              value.setPackageTypeIndex(index ?? 0);
            },
            child: Container(
              margin: EdgeInsets.only(right: 12),
              padding: EdgeInsets.all(1.5), // border thickness
              decoration: BoxDecoration(
                boxShadow:
                    value.packageIndex == index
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
                        ]
                        : [],
                borderRadius: BorderRadius.circular(24),
                gradient:
                    value.packageIndex == index
                        ? LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xff52CFD2), Color(0xff4B8FBE)],
                        )
                        : null,
                color: value.packageIndex == index ? null : AppColors.greyEA,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22), // slightly smaller radius
                  color: AppColors.white,
                ),
                width: size.width * 0.63,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        packageType ?? "",
                        style: AppTypography.titleLarge.copyWith(fontSize: 24),
                      ),
                    ),
                    Text(
                      "1h work",
                      style: AppTypography.labelLarge.copyWith(
                        fontFamily: "Inter",
                        fontSize: 16,
                        color: AppColors.grey66,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        "£55.99",
                        style: AppTypography.titleMedium.copyWith(color: AppColors.blue0B),
                      ),
                    ),
                    CommonTextButton(
                      margin: EdgeInsets.only(left: 24, right: 24, top: 10, bottom: 20),
                      showIcon: true,
                      textColor: AppColors.white,
                      backgroundColor: AppColors.blue4B,
                      text: "Select",
                      textStyle: AppTypography.labelLarge.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontFamily: "Inter",
                        fontSize: 14,
                      ),
                      onTap: () {
                        value.setCategoryName();
                        value.setCurrentCar();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ExtraServicePage()),
                        );
                      },
                    ),
                    Divider(height: 0),
                    if (isFullPackage ?? false)
                      Container(
                        padding: EdgeInsets.only(left: 24, right: 24, top: 16),
                        child: Center(
                          child: Text(
                            "Both interior and exterior cleaning services.",
                            textAlign: TextAlign.center,
                            style: AppTypography.labelLarge.copyWith(
                              color: AppColors.grey10,
                              fontFamily: "inter",
                            ),
                          ),
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.only(top: 8, bottom: 8),
                        shrinkWrap: true,
                        itemCount: detailingItems.length,
                        itemBuilder: (context, index) {
                          return CommonRowDetailingScreen(text: detailingItems[index]);
                        },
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
