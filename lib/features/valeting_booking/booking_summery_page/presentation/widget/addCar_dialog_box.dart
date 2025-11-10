import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:fresh/features/valeting_booking/service_selection_page/presention/pages/service_selection_page.dart';
import 'package:fresh/widget/custom_text_field.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/text_theme.dart';
import '../../../../../widget/custom_label_widget.dart';
import '../../../add_car_page/presentation/data/car_model.dart';

class AddCarDialogBox extends StatefulWidget {
  const AddCarDialogBox({super.key});

  @override
  State<AddCarDialogBox> createState() => _AddCarDialogBoxState();
}

CarModel newCarModel = CarModel();
TextEditingController newCarModelRegCtrl = TextEditingController();
TextEditingController newCarModelNameCtrl = TextEditingController();
CarModel? selectedCar;

class _AddCarDialogBoxState extends State<AddCarDialogBox> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 25),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
        child: Consumer<ValetingBookingProvider>(
          builder:
              (context, value, child) => SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 1),
                                blurRadius: 2,
                                color: const Color(0xff101828).withValues(alpha: 0.05),
                              ),
                            ],
                            border: Border.all(color: AppColors.greyEA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Image.asset(AppImages.carIcon, height: 16),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Icon(Icons.close_rounded, size: 24, color: AppColors.grey66),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),
                    Text(
                      "Add Car",
                      style: AppTypography.titleLarge.copyWith(
                        fontFamily: "Inter",
                        color: AppColors.grey10,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      hintText: "Registration number",
                      suffixIcon: SvgPicture.asset(AppImages.hintIcon),
                      controller: newCarModelRegCtrl,
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 12),
                    _carModelField(),
                    if (value.isDropDownOpen) _dropDownCarList(value),
                    const Divider(color: AppColors.greyEA, height: 30),
                    Row(
                      children: [
                        SizedBox(
                          height: 20,
                          width: 20,
                          child: Checkbox(
                            side: const BorderSide(color: AppColors.greyDO),
                            activeColor: AppColors.blueF0,
                            checkColor: AppColors.blue4B,
                            overlayColor: const WidgetStatePropertyAll(Color(0xffFFFFFF)),
                            value: value.isApplySameService,
                            onChanged: (val) {
                              value.setApplySameService(val ?? false);
                            },
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                        const SizedBox(width: 13),
                        Text(
                          "Apply same service",
                          style: AppTypography.titleSmall.copyWith(
                            color: AppColors.grey47,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    if (value.isApplySameService == true) ...[
                      const SizedBox(height: 18),
                      Text(
                        "Apply same service as:",
                        style: AppTypography.labelLarge.copyWith(
                          color:
                              value.isApplySameService != true
                                  ? AppColors.greyDO
                                  : AppColors.grey34,
                          fontFamily: "Inter",
                        ),
                      ),

                      const SizedBox(height: 9),

                      Container(
                        padding: const EdgeInsets.only(left: 14, top: 10, bottom: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.greyDO),
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 1),
                              blurRadius: 2,
                              color: const Color(0xff101828).withValues(alpha: 0.05),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Text(
                              selectedCar?.carModel ?? "Select car",
                              style: AppTypography.bodyLarge.copyWith(color: AppColors.grey47),
                            ),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.only(right: 16, left: 16),
                              child: GestureDetector(
                                onTap: value.setAddedCarDropDownVal,
                                child:
                                    value.isApplySameService == true
                                        ? Icon(
                                          value.isAddedCarDropDownOpen
                                              ? Icons.keyboard_arrow_up_rounded
                                              : Icons.keyboard_arrow_down_rounded,
                                          color: AppColors.grey66,
                                        )
                                        : SizedBox(),
                              ),
                            ),
                          ],
                        ),
                      ),

                      if (value.isAddedCarDropDownOpen && value.isApplySameService == true)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border(
                              right: BorderSide(color: AppColors.greyEA),
                              left: BorderSide(color: AppColors.greyEA),
                              bottom: BorderSide(color: AppColors.greyEA),
                            ),
                            color: Colors.transparent,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: value.carList.length > 3 ? 140 : double.infinity,
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.only(left: 10),
                              shrinkWrap: true,
                              physics: const ClampingScrollPhysics(),
                              itemCount: value.carsList.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    var car = value.carsList[index];
                                    newCarModel.carModel = newCarModelNameCtrl.text;
                                    newCarModel.regNumber = newCarModelRegCtrl.text;
                                    newCarModel.categoryName = car.categoryName;
                                    newCarModel.carService = car.carService;
                                    newCarModel.carExtraService = car.carExtraService;
                                    setState(() {
                                      selectedCar = value.carsList[index];
                                      value.setAddedCarDropDownVal(); // close dropdown
                                    });
                                  },
                                  child: CustomLabelWidget(
                                    buttonTextSize: 15,
                                    buttonText: value.carsList[index].carModel,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                    const Divider(color: AppColors.greyDO, height: 32),

                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 43, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: AppColors.greyDO),
                            ),
                            child: Text(
                              "Cancel",
                              style: AppTypography.titleLarge.copyWith(
                                color: AppColors.grey34,
                                fontSize: 16,
                                fontFamily: "Inter",
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            if (value.isApplySameService == true) {
                              newCarModel.regNumber = newCarModelRegCtrl.text;

                              value.setCurrentBookingCar(newCarModel);
                              value.addCar();
                              Navigator.pop(context);
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => ServiceSelectionPage()),
                              );
                            }
                          },

                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 51, vertical: 10),
                            decoration: BoxDecoration(
                              color: AppColors.blue00,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: AppColors.blue00),
                            ),
                            child: Text(
                              "Next",
                              style: AppTypography.titleLarge.copyWith(
                                color: AppColors.white,
                                fontSize: 16,
                                fontFamily: "Inter",
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}

SingleChildScrollView _dropDownCarList(ValetingBookingProvider value) {
  return SingleChildScrollView(
    child: Container(
      padding: EdgeInsets.only(bottom: 8, top: 8),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: AppColors.greyEA),
          left: BorderSide(color: AppColors.greyEA),
          bottom: BorderSide(color: AppColors.greyEA),
        ),
        color: Colors.transparent,
      ),
      height: 120, //drop down list size
      child: ListView.builder(
        padding: EdgeInsets.only(top: 2, left: 10),
        itemCount: value.carList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              newCarModelNameCtrl.text = value.carList[index];
              value.setDropDownVal();
              value.setCarModel(newCarModelNameCtrl.text);
            },
            child: CustomLabelWidget(buttonTextSize: 15, buttonText: value.carList[index]),
          );
        },
      ),
    ),
  );
}

Consumer<ValetingBookingProvider> _carModelField() {
  return Consumer<ValetingBookingProvider>(
    builder:
        (context, value, child) => CustomTextField(
          controller: newCarModelNameCtrl,
          onChanged: (val) {
            if (val.isNotEmpty) {
              value.searchCars(val);
            }
            value.setCarModel(val);
          },
          hintText: "e.g. Ford Fiesta",
          suffixIcon: GestureDetector(
            onTap: () {
              if (newCarModelNameCtrl.text.trim().isEmpty) {
                value.searchCars("");
              } else {
                value.setCarModel(newCarModelNameCtrl.text.toString());
              }
              value.setDropDownVal();
            },
            child:
                value.isDropDownOpen
                    ? Icon(Icons.keyboard_arrow_up_sharp, size: 15)
                    : Icon(Icons.keyboard_arrow_down_sharp, size: 15),
          ),
        ),
  );
}
