import 'package:flutter/material.dart';
import 'package:fresh/core/theme/text_theme.dart' show AppTypography;

import '../../../../../../core/constants/app_colors.dart';

class CommonBackButton extends StatelessWidget {
  const CommonBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.only(top: 12, bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(Icons.arrow_back_ios_sharp, color: AppColors.blue34, size: 13),
            SizedBox(width: 5),
            Text(
              "Back",
              style: AppTypography.labelLarge.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: AppColors.blue34,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
