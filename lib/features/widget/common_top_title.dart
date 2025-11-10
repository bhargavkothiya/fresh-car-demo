import 'package:flutter/cupertino.dart';

import '../../core/theme/text_theme.dart';

class CommonTopTitle extends StatelessWidget {
  final String text;

  const CommonTopTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            text ?? "text",
            style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
