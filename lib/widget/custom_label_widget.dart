import 'package:flutter/cupertino.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/text_theme.dart';

class CustomLabelWidget extends StatelessWidget {
  final String? buttonText;
  final double? buttonTextSize;
  final FontWeight? buttonFontWeight;
  final Color? buttonTextColor;

  const CustomLabelWidget({
    super.key,
    this.buttonTextColor,
    this.buttonFontWeight,
    this.buttonTextSize,
    this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        buttonText ?? "labelText",
        style: AppTypography.titleSmall.copyWith(
          fontWeight: buttonFontWeight ?? FontWeight.w600,
          fontSize: buttonTextSize ?? 14,
          color: buttonTextColor ?? AppColors.black34,
        ),
      ),
    );
  }
}
