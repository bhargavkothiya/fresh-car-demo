import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/theme/text_theme.dart';

class CommonInfoRow extends StatelessWidget {
  final Color? labelTextColor;
  final Color? valueTextColor;
  final String? label;
  final String? value;

  const CommonInfoRow({
    this.value,
    this.label,
    super.key,
    this.labelTextColor,
    this.valueTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label ?? "leadingText",
          style: AppTypography.bodyLarge.copyWith(color: labelTextColor ?? AppColors.black10),
        ),
        Spacer(),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0XFFEAECF0)),
            color: Colors.transparent,
          ),
          child: Text(
            value ?? "endText",
            style: AppTypography.bodyLarge.copyWith(color: valueTextColor ?? AppColors.black10),
          ),
        ),
      ],
    );
  }
}
