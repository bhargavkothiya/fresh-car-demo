import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/core/theme/text_theme.dart';
import 'package:fresh/features/valeting_booking/postcode_page/presentation/pages/postcode_page.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:fresh/widget/common_appbar.dart';
import 'package:fresh/widget/custom_label_widget.dart';
import 'package:fresh/widget/custom_text_field.dart';
import 'package:fresh/widget/custom_title_widget.dart';
import 'package:provider/provider.dart';

import '../../../../../widget/custom_textButton.dart';
import '../../../service_selection_page/presention/pages/service_selection_page.dart';

class AddCarPage extends StatefulWidget {
  const AddCarPage({super.key});

  @override
  State<AddCarPage> createState() => _AddCarPageState();
}

class _AddCarPageState extends State<AddCarPage> {
  TextEditingController carModelCtrl = TextEditingController();
  TextEditingController carRegiCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
      appBar: CommonAppbar(bottomBorder: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: size.height * 0.15, left: 16, right: 16, bottom: 15),
        child: Consumer<ValetingBookingProvider>(
          builder:
              (context, valetingBookingProvider, child) =>
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTitleWidget(title: "Post Code:", titleSize: 20),
                  _postCodeSection(valetingBookingProvider, context),
                  _divider(),
                  CustomTitleWidget(title: "Tell us about your vehicle:", titleSize: 20),
                  SizedBox(height: 16),
                  carRegField(),
                  SizedBox(height: 16),
                  _carModelField(),
                  if (valetingBookingProvider.isDropDownOpen)
                    _dropDownCarList(valetingBookingProvider),
                  _bottomDivider(valetingBookingProvider),
                  _submitButton(),
                  SizedBox(height: size.height * 0.01),
                ],
              ),
        ),
      ),
    );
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
                carModelCtrl.text = value.carList[index];
                value.setDropDownVal();
                value.setCarModel(carModelCtrl.text);
              },
              child: CustomLabelWidget(buttonTextSize: 15, buttonText: value.carList[index]),
            );
          },
        ),
      ),
    );
  }

  Consumer<ValetingBookingProvider> _submitButton() {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) =>
          CommonTextButton(
            text: "See prices for my car",
            onTap: () {
              if (value.carModel != null) {
                value.setCurrentCar();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ServiceSelectionPage()),
                );
              }
            },
            backgroundColor: carModelCtrl.text.isEmpty ? AppColors.greyDO : AppColors.blue4B,
            textColor: carModelCtrl.text.isEmpty ? AppColors.grey98 : AppColors.white,
          ),
    );
  }

  Padding _bottomDivider(ValetingBookingProvider valetingBookingProvider) {
    return Padding(
      padding: EdgeInsets.only(top: valetingBookingProvider.isDropDownOpen ? 0 : 16, bottom: 16),
      child: Divider(color: AppColors.greyEA),
    );
  }

  Consumer<ValetingBookingProvider> _carModelField() {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) =>
          CustomTextField(
            label: "Car make & model",
            controller: carModelCtrl,
            onChanged: (val) {
              if (val.isNotEmpty) {
                value.searchCars(val);
              }
              value.setCarModel(val);
            },
            hintText: "e.g. Ford Fiesta",
            suffixIcon: GestureDetector(
              onTap: () {
                if (carModelCtrl.text
                    .trim()
                    .isEmpty) {
                  value.searchCars("");
                } else {
                  value.setCarModel(carModelCtrl.text);
                }
                value.setDropDownVal();
              },
              child: Container(
                color: Colors.transparent,
                padding: EdgeInsets.only(left: 30, right: 15),
                child: Icon(
                  value.isDropDownOpen
                      ? Icons.keyboard_arrow_up_sharp
                      : Icons.keyboard_arrow_down_sharp,
                  size: 22, // increase icon size
                ),
              ),
            ),
          ),
    );
  }

  Consumer<ValetingBookingProvider> carRegField() {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) =>
          CustomTextField(
            label: "Car Registration",
            onChanged: (val) {
              value.setCarRegNumber(val);
            },
            controller: carRegiCtrl,
            hintText: "e.g GJ05ev 4676",
            suffixIcon: SvgPicture.asset(AppImages.hintIcon),
          ),
    );
  }

  Padding _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Divider(color: AppColors.greyEA),
    );
  }

  Padding _postCodeSection(ValetingBookingProvider valetingBookingProvider, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Image.asset(AppImages.locationIcon, height: 16),
          SizedBox(width: 5),
          Text(
            valetingBookingProvider.postCode ?? "",
            style: AppTypography.bodyMedium.copyWith(
              fontFamily: "Inter",
              color: AppColors.black34,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap:
                () =>
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PostcodePage()),
                ),
            child: Text(
              "Change",
              style: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: "Inter",
                color: AppColors.blue34,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
