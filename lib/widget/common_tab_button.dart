import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/provider/valeting_booking_provider.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_colors.dart';

class ServiceTab extends StatelessWidget {
  final String? image;
  final int? index;

  final double? boxRadius;
  final String? buttonText;
  final VoidCallback? onTap;
  final Color? tabColor;
  final Color? tabBorderColor;

  const ServiceTab({
    this.tabBorderColor,
    this.tabColor,
    this.onTap,
    this.buttonText,

    super.key,

    this.boxRadius,
    this.index,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ValetingBookingProvider>(
      builder:
          (context, value, child) => GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.all(7),
              decoration: BoxDecoration(
                boxShadow:
                    value.serviceIndex == index
                        ? [
                          BoxShadow(
                            offset: Offset(0, 1),
                            blurRadius: 2,
                            color: Color(0xff101828).withValues(alpha: 0.06),
                          ),
                          BoxShadow(
                            offset: Offset(0, 1),
                            blurRadius: 3,
                            color: Color(0xff101828).withValues(alpha: 0.10),
                          ),
                          BoxShadow(
                            blurRadius: 6,
                            color: Color(0xff0086C9).withValues(alpha: 0.10),
                          ),
                        ]
                        : [],
                color: value.serviceIndex == index ? AppColors.blueF0 : AppColors.white,
                border: Border.all(
                  color: value.serviceIndex == index ? AppColors.blue36 : AppColors.white,
                ),
                borderRadius: BorderRadius.all(Radius.circular(boxRadius ?? 99)),
              ),
              child: Container(
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(99)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (image != null) Image.asset(image ?? "", height: 20),

                    SizedBox(width: 10),
                    Text(
                      buttonText ?? "Button Text",
                      style: TextStyle(
                        color: Color(0xff4B8FBE),
                        fontSize: 18,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
