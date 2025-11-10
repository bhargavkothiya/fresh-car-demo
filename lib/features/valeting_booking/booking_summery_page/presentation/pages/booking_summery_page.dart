import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/features/widget/common_top_title.dart';
import 'package:fresh/widget/common_appbar.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/text_theme.dart';
import '../../../../../widget/custom_textButton.dart';
import '../../../../widget/common_bottomsheet_row.dart';
import '../../../SlotSelectorPage/prsentation/pages/SlotSelectorPage.dart';
import '../../../provider/valeting_booking_provider.dart';
import '../../../valeting_select_page/presentation/pages/widget/common_back_button.dart';
import '../widget/addCar_dialog_box.dart';

class BookingSummeryPage extends StatelessWidget {
  const BookingSummeryPage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CommonAppbar(),
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Consumer<ValetingBookingProvider>(
          builder:
              (context, value, child) => Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CommonBackButton(),
                          CommonTopTitle("Booking Summery"),
                          SizedBox(height: 16),
                          ListView.builder(
                            controller: ScrollController(),
                            shrinkWrap: true,
                            itemCount: value.carsList.length,
                            itemBuilder: (context, index) => _serviceSummaryCardWidget(index),
                          ),
                          _addAnotherCardWidget(size, context),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Divider(color: AppColors.greyEA),
                  ),
                  Row(
                    children: [
                      Text(
                        "Total:",
                        style: AppTypography.titleMedium.copyWith(color: AppColors.blue0B),
                      ),
                      Spacer(),
                      Text(
                        "£55.99",
                        style: AppTypography.titleLarge.copyWith(
                          color: AppColors.blue0B,
                          fontSize: 30,
                        ),
                      ),
                    ],
                  ),
                  _bottomButton(context),
                ],
              ),
        ),
      ),
    );
  }

  CommonTextButton _bottomButton(BuildContext context) {
    return CommonTextButton(
      textStyle: AppTypography.bodyLarge.copyWith(
        fontFamily: "inter",
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => SlotSelectionPage()));
      },
      borderColor: AppColors.blue00,
      margin: EdgeInsets.only(top: 10, bottom: 10),
      text: 'Find a slot',
      textColor: AppColors.white,
      backgroundColor: AppColors.blue00,
    );
  }

  GestureDetector _addAnotherCardWidget(Size size, BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(context: context, builder: (context) => AddCarDialogBox());
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 18),
        padding: EdgeInsets.symmetric(vertical: 44),
        width: size.width,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 2,
              offset: Offset(0, 1),
              color: AppColors.grey10.withOpacity(0.05),
            ),
          ],
          color: AppColors.blueF0,
          border: Border.all(color: AppColors.blueB9),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_rounded, color: AppColors.blue02, size: 15),
              SizedBox(width: 4),
              Text(
                "Add another car",
                style: AppTypography.bodyLarge.copyWith(
                  fontFamily: "Inter",
                  fontSize: 16,
                  color: AppColors.blue02,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _serviceSummaryCardWidget(int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 2,
            offset: Offset(0, 1),
            color: AppColors.grey10.withValues(alpha: 0.06),
          ),
          BoxShadow(
            blurRadius: 3,
            offset: Offset(0, 1),
            color: AppColors.grey10.withValues(alpha: 0.1),
          ),
        ],
        color: AppColors.white,
        border: Border.all(color: AppColors.greyEA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Consumer<ValetingBookingProvider>(
        builder: (context, value, child) {
          final car = value.carsList[index];
          final extraServiceList = car.carExtraService ?? [];

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.directions_car_sharp, color: AppColors.black10, size: 22),
                    SizedBox(width: 8),
                    Text(
                      car.carModel ?? "Car",
                      style: TextStyle(
                        fontFamily: "Nunito",
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: AppColors.greyOC,
                      ),
                    ),
                    Spacer(),
                    if (value.carsList.length > 1)
                      GestureDetector(
                        onTap: () => value.deleteCar(index),
                        child: Icon(Icons.delete_rounded, size: 20, color: AppColors.greyOC),
                      ),
                  ],
                ),
                SizedBox(height: 16),
                CommonInfoRow(
                  label: "Reg:",
                  value: car.regNumber,
                  labelTextColor: AppColors.greyOC,
                  valueTextColor: AppColors.greyOC,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(color: AppColors.greyEA),
                ),
                CommonInfoRow(label: "Service:", value: car.carService),
                SizedBox(height: 5),
                CommonInfoRow(label: "Type:", value: car.categoryName),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: AppColors.greyEA),
                ),

                if (extraServiceList.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Extras:",
                        style: AppTypography.bodyLarge.copyWith(color: AppColors.greyOC),
                      ),
                    ],
                  ),
                  Container(
                    alignment: Alignment.topRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        extraServiceList.length > 2 ? 3 : extraServiceList.length,
                        (extraIndex) {
                          if (extraServiceList.length > 2 && extraIndex == 2) {
                            final remaining = extraServiceList.length - 2;
                            return _buildExtraServiceBox("+$remaining more");
                          }
                          return _buildExtraServiceBox(extraServiceList[extraIndex]);
                        },
                      ),
                    ),
                  ),
                ],

                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      Text(
                        "Total:",
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.greyOC,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "£55.99", // You can make this dynamic later
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.greyOC,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                CommonTextButton(
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => ServiceSelectionPage(index: index)),
                    // );
                  },
                  backgroundColor: AppColors.blueF0,
                  borderColor: AppColors.blueB9,
                  padding: EdgeInsets.symmetric(vertical: 8),
                  text: "Edit",
                  textStyle: AppTypography.bodyLarge.copyWith(
                    fontFamily: "Inter",
                    fontSize: 14,
                    color: AppColors.blue02,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildExtraServiceBox(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.greyEA),
        color: AppColors.greyF9,
      ),
      child: Text(
        text,
        style: AppTypography.bodyLarge.copyWith(
          color: AppColors.black10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
