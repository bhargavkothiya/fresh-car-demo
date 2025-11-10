import 'package:flutter/material.dart';
import 'package:fresh/auth/presentation/widgets/email_field.dart';
import 'package:fresh/features/valeting_booking/postcode_page/presentation/pages/postcode_page.dart';
import 'package:fresh/widget/custom_logo_widget.dart';
import 'package:fresh/widget/custom_textButton.dart';
import 'package:fresh/widget/custom_text_field.dart';
import 'package:fresh/widget/custom_title_widget.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/text_theme.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    final GlobalKey<FormState> key = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              CustomLogoWidget(),
              CustomTitleWidget(title: "Welcome back"),
              SizedBox(height: 8),
              Text(
                "Welcome back! Please enter your details.",
                style: AppTypography.titleSmall.copyWith(color: AppColors.grey66, fontSize: 16),
              ),
              SizedBox(height: 32),
              EmailField(validateKey: key),
              SizedBox(height: 15),
              CustomTextField(label: "Password", isPassword: true, hintText: "Enter your password"),
              SizedBox(height: 24),
              GestureDetector(
                onTap: () {},
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Forgot password',
                      style: AppTypography.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        fontFamily: "Inter",
                        color: AppColors.blue34,
                      ),
                    ),
                  ],
                ),
              ),
              CommonTextButton(
                margin: EdgeInsets.only(top: 24, bottom: 32),
                text: "Sign in",
                onTap: () {},
                borderColor: AppColors.blue4B,
                backgroundColor: AppColors.blue4B,
                textColor: AppColors.white,
              ),

              Row(
                children: [
                  Expanded(child: Divider(color: Color(0xffEAECF0))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "New Customer?",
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

              CommonTextButton(
                margin: EdgeInsets.only(top: 32),
                text: "Continue Without Account",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PostcodePage()));
                },
                borderColor: AppColors.blueB9,
                textColor: AppColors.blue34,
                backgroundColor: AppColors.blueF0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
