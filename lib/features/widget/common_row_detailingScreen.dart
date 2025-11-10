import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';
import '../../core/theme/text_theme.dart';

class CommonRowDetailingScreen extends StatelessWidget {
  final String? text;

  const CommonRowDetailingScreen({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 7),
      child: Row(
        children: [
          Text(text ?? "Text", style: AppTypography.bodyLarge.copyWith(color: AppColors.grey66)),
          Spacer(),
          SvgPicture.asset(AppImages.hintIcon),
        ],
      ),
    );
  }
}
