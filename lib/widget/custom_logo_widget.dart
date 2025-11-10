import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_images.dart';

class CustomLogoWidget extends StatelessWidget {
  const CustomLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: EdgeInsets.only(top: size.height * 0.19, bottom: size.height * 0.05),
      child: SizedBox(child: Image.asset(AppImages.loginScreenLogo, height: 60, width: 91)),
    );
  }
}
