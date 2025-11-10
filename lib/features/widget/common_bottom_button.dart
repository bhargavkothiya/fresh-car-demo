import 'package:flutter/cupertino.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/core/theme/text_theme.dart';

class CommonBottomButton extends StatelessWidget {
  final String? buttonText;
  final VoidCallback? onTap;

  const CommonBottomButton({super.key, this.buttonText, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(top: 8, right: 8),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: Color(0xffF0F9FF),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: Color(0xffB9E6FE)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              buttonText ?? "ButtonText",
              style: AppTypography.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.blue34,
              ),
            ),
            SizedBox(width: 8),
            Image.asset(AppImages.exportIcon, height: 20, width: 20),
          ],
        ),
      ),
    );
  }
}
