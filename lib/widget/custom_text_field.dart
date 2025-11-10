import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/text_theme.dart';

class CustomTextField extends StatefulWidget {
  final FontWeight? labelFontWeight;
  final String? label;
  final String? hintText;
  final bool? isPassword;

  // final bool? isDropDown;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final Function? onTap;
  final Function(String)? onSubmitted;
  final bool? readOnly;
  final bool? enabled;
  final String? errorText;
  final bool? isValidate;

  const CustomTextField({
    super.key,
    this.labelFontWeight,
    this.label,
    this.hintText,
    this.isPassword,
    this.controller,
    this.keyboardType,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.readOnly,
    this.enabled,
    this.errorText,
    // this.isDropDown,
    this.onTap,
    this.isValidate,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final bool isPasswordField = widget.isPassword ?? false;

    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((widget.label ?? '').isNotEmpty)
            Text(
              widget.label!,
              style: AppTypography.labelLarge.copyWith(
                color: AppColors.black34,
                fontFamily: "Inter",
                fontWeight: widget.labelFontWeight,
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
            child: TextField(
              onTap: () => widget.onTap,
              controller: widget.controller,
              keyboardType: widget.keyboardType ?? TextInputType.text,
              obscureText:
                  isPasswordField ? context.watch<ValetingBookingProvider>().obSecureText : false,
              maxLines: isPasswordField ? 1 : (widget.maxLines ?? 1),
              readOnly: widget.readOnly ?? false,
              enabled: widget.enabled ?? true,
              onChanged: widget.onChanged,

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
                hintText: widget.hintText,
                hintStyle: AppTypography.titleSmall.copyWith(color: AppColors.grey66, fontSize: 16),
                errorText: widget.errorText,
                prefixIcon: widget.prefixIcon,
                suffixIcon:
                    isPasswordField
                        ? Consumer<ValetingBookingProvider>(
                          builder:
                              (context, value, child) => GestureDetector(
                                child: Icon(
                                  value.obSecureText ? Icons.visibility_off : Icons.visibility,
                                  color: AppColors.grey66,
                                ),
                                onTap: () {
                                  value.toggleObSecureText(_obscureText);
                                },
                              ),
                        )
                        : (widget.suffixIcon != null
                            ? Padding(
                              padding: const EdgeInsets.only(top: 16, bottom: 16),
                              child: widget.suffixIcon,
                            )
                            : null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
