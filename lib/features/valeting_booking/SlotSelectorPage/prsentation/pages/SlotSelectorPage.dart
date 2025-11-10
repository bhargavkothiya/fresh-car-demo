import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/valeting_select_page/presentation/pages/widget/common_back_button.dart';
import 'package:fresh/widget/common_appbar.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/text_theme.dart';
import '../../../../../widget/car_bottom_widget.dart';
import '../../../provider/valeting_booking_provider.dart';

class SlotSelectionPage extends StatefulWidget {
  const SlotSelectionPage({super.key});

  @override
  State<SlotSelectionPage> createState() => _SlotSelectionPageState();
}

class _SlotSelectionPageState extends State<SlotSelectionPage> {
  late DraggableScrollableController _bottomSheetController;

  @override
  void initState() {
    super.initState();
    _bottomSheetController = DraggableScrollableController();
  }

  @override
  void dispose() {
    _bottomSheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<ValetingBookingProvider>(
        builder: (context, value, _) {
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap:
                value.carBottomSheetExtent > 0.11
                    ? () {
                      value.collapseBottomSheet(_bottomSheetController);
                    }
                    : null,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Column(
                    children: [
                      CommonAppbar(),
                      Expanded(child: body(size, value)),
                      SizedBox(height: 75),
                    ],
                  ),
                ),
                if (value.carBottomSheetExtent > 0.11)
                  AnimatedOpacity(
                    opacity: ((value.carBottomSheetExtent - 0.10) * 2.5).clamp(0.0, 1.0),
                    duration: Duration(milliseconds: 50),
                    child: Container(color: Color(0xff101828).withValues(alpha: 0.7)),
                  ),
                CarBottomWidget(
                  size: size,
                  controller: _bottomSheetController,
                  onSheetSizeChanged: (sheetSize) {
                    value.setCarBottomSheetSize(sheetSize);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget body(Size size, value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonBackButton(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Choose your valeter Bhargav:",
                  style: AppTypography.titleLarge.copyWith(fontSize: 20),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Text(
                  "Valeter:",
                  style: AppTypography.titleLarge.copyWith(fontSize: 14, color: AppColors.grey66),
                ),

                Container(
                  margin: EdgeInsets.only(left: 10, right: 24),
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        color: Color(0xff101828).withValues(alpha: 0.05),
                      ),
                    ],
                    border: Border.all(color: AppColors.greyDO),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Month",
                        style: AppTypography.titleLarge.copyWith(
                          fontSize: 14,
                          color: AppColors.black34,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.black34, size: 25),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        color: Color(0xff101828).withValues(alpha: 0.05),
                      ),
                    ],
                    border: Border.all(color: AppColors.greyDO),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, color: AppColors.black34, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "Select Date",
                        style: AppTypography.titleLarge.copyWith(
                          fontSize: 14,
                          color: AppColors.black34,
                        ),
                      ),
                      SizedBox(width: 3),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Divider(color: AppColors.greyEA),
            ),
          ],
        ),
      ),
    );
  }

  Text commonLabel(String text) {
    return Text(
      text,
      style: AppTypography.displayMedium.copyWith(fontSize: 18, color: AppColors.grey10),
    );
  }
}
