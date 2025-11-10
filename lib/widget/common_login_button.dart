import 'package:flutter/material.dart';

import '../core/constants/app_images.dart';
import '../features/valeting_booking/postcode_page/presentation/pages/postcode_page.dart';

class CommonLoginButton extends StatelessWidget {
  const CommonLoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => PostcodePage()));
      },
      child: Row(
        children: [
          Image.asset(AppImages.loginUserIcon, height: 15, width: 13),
          SizedBox(width: 8),
          Text(
            "Login",
            style: TextStyle(
              color: Color(0xff3478AA),
              fontSize: 14,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
