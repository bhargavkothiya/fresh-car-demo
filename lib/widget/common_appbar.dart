import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_images.dart';
import 'common_login_button.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final bool showLoginButton;
  final bool bottomBorder;

  const CommonAppbar({
    super.key,
    this.height = 88,
    this.showLoginButton = true,
    this.bottomBorder = true,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.white,
      toolbarHeight: height,
      backgroundColor: AppColors.white,
      automaticallyImplyLeading: false,

      titleSpacing: 0,
      title: Container(
        width: double.infinity,
        decoration:
            bottomBorder
                ? BoxDecoration(
                  color: Colors.white,
                  border: const Border(
                    bottom: BorderSide(color: Color(0xffCCFBFE)),
                    top: BorderSide(color: Colors.white),
                  ),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 3),
                      blurRadius: 2,
                      color: Color(0xff101828).withOpacity(0.06),
                    ),
                    BoxShadow(
                      offset: Offset(0, 3),
                      blurRadius: 3,
                      color: Color(0xff101828).withOpacity(0.1),
                    ),
                  ],
                )
                : BoxDecoration(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          child: Row(
            children: [
              Image.asset(AppImages.loginScreenLogo, height: 48),
              const Spacer(),
              if (showLoginButton) const CommonLoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}
