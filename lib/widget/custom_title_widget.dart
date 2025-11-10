import 'package:flutter/cupertino.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/text_theme.dart';

class CustomTitleWidget extends StatelessWidget {
  final String? title;
  final double? titleSize;
  final FontWeight? fontWeight;

  const CustomTitleWidget({super.key, this.title, this.titleSize, this.fontWeight});

  @override
  Widget build(BuildContext context) {
    return Text(
      title ?? "Enter Title",
      style: AppTypography.titleLarge.copyWith(
        fontSize: titleSize ?? 30,
        fontWeight: fontWeight ?? FontWeight.w600,
        color: AppColors.black10,
      ),
    );
  }
}
