import 'package:flutter/material.dart';
import 'package:fresh/auth/presentation/Pages/login_page.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/core/theme/text_theme.dart';
import 'package:fresh/features/valeting_booking/add_car_page/presentation/pages/add_car_page.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:fresh/widget/custom_textButton.dart';
import 'package:fresh/widget/custom_text_field.dart';
import 'package:fresh/widget/custom_title_widget.dart';
import 'package:provider/provider.dart';

import '../../../../../widget/custom_label_widget.dart';

class PostcodePage extends StatefulWidget {
  const PostcodePage({super.key});

  @override
  State<PostcodePage> createState() => _PostcodePageState();
}

class _PostcodePageState extends State<PostcodePage> {
  TextEditingController postCodeFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Color(0xffFFFFFF),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: size.height * 0.19, bottom: size.height * 0.05),
                child: SizedBox(
                  child: Image.asset(AppImages.loginScreenLogo, height: 60, width: 91),
                ),
              ),

              CustomTitleWidget(title: "New User?", titleSize: 22, fontWeight: FontWeight.w700),
              SizedBox(height: 8),
              CustomLabelWidget(
                buttonText: "Find Fresh services in your area!",
                buttonTextSize: 18,
                buttonFontWeight: FontWeight.w400,
                buttonTextColor: AppColors.grey66,
              ),

              SizedBox(height: 32),
              Consumer<ValetingBookingProvider>(
                builder: (context, value, child) {
                  return CustomTextField(
                    controller: postCodeFieldController,
                    hintText: "Post Code",
                    onChanged: (val) {
                      value.setPostCode(val);
                    },
                    suffixIcon: Image.asset(AppImages.helpIcon, height: 3.5),
                  );
                },
              ),

              Consumer<ValetingBookingProvider>(
                builder: (context, value, child) {
                  return CommonTextButton(
                    margin: EdgeInsets.only(top: 32),
                    text: "Find Service near me",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddCarPage()),
                      );
                    },
                    backgroundColor:
                        value.postCode!.isNotEmpty ? AppColors.blue34 : AppColors.greyDO,
                    borderColor: value.postCode!.isNotEmpty ? AppColors.blue34 : AppColors.greyDO,
                    textColor: value.postCode!.isNotEmpty ? AppColors.white : AppColors.grey66,
                  );
                },
              ),
              SizedBox(height: 32),
              Row(
                children: [
                  Expanded(child: Divider(color: Color(0xffEAECF0))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      "or",
                      style: TextStyle(
                        fontFamily: "Inter",
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff475467),
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xffEAECF0))),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(top: 32, bottom: 10),
                child: Text(
                  "Booked before? ",
                  style: AppTypography.titleLarge.copyWith(
                    fontSize: 20,
                    color: AppColors.black10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              CustomLabelWidget(
                buttonText: "Log in to load your details and book faster",
                buttonTextSize: 18,
                buttonFontWeight: FontWeight.w400,
                buttonTextColor: AppColors.grey66,
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                },
                child: Container(
                  margin: EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: AppColors.greyDO),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 10),
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      "Login",
                      style: AppTypography.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.black34,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
