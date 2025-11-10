import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/theme/text_theme.dart';

class CommonTextButton extends StatelessWidget {
  final bool? showIcon;

  final String? text;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final TextStyle? textStyle;

  const CommonTextButton({
    super.key,
    this.showIcon,
    this.text,
    this.onTap,
    this.textColor,
    this.borderColor,
    this.margin,
    this.padding,
    this.backgroundColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin ?? const EdgeInsets.only(top: 16),
        padding: padding ?? const EdgeInsets.symmetric(vertical: 10),
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.blue34,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (showIcon == true) Icon(Icons.add, color: AppColors.white),
            if (showIcon == true) SizedBox(width: 8),
            Text(
              text ?? "Text",
              style:
                  textStyle ??
                  AppTypography.bodyLarge.copyWith(
                    fontSize: 16,
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
