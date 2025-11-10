import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/text_theme.dart';

class EmailField extends StatelessWidget {
  final GlobalKey<FormState> validateKey;

  const EmailField({super.key, required this.validateKey});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: validateKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Email",
            style: AppTypography.labelLarge.copyWith(
              color: AppColors.black34,
              fontFamily: "Inter",
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.grey10.withAlpha(13),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextFormField(
              onChanged: (value) {
                validateKey.currentState!.validate();
              },
              validator: (value) {
                if (value == null) {
                  return null;
                }
                if (EmailValidator.validate(value ?? "") == false) {
                  return "Enter proper email address";
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                contentPadding: EdgeInsets.only(left: 14, top: 10, bottom: 10),
                filled: true,
                fillColor: Colors.white,

                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primaryColor),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.greyDO),
                  borderRadius: BorderRadius.circular(8),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.red),
                  borderRadius: BorderRadius.circular(8),
                ),
                hintText: "Enter your email",
                hintStyle: AppTypography.titleSmall.copyWith(color: AppColors.grey66, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
