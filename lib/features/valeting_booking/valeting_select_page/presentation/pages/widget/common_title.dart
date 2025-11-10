import 'package:flutter/cupertino.dart';

import '../../../../../../core/theme/text_theme.dart';

class CommonTitle extends StatelessWidget {
  final String? titleText;

  const CommonTitle({super.key, this.titleText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            titleText ?? "Title Text",
            style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
