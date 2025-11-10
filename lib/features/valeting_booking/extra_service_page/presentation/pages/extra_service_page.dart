import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/extra_service_page/presentation/widgte/radio_button.dart';
import 'package:fresh/features/valeting_booking/valeting_select_page/presentation/pages/widget/common_back_button.dart';
import 'package:fresh/widget/common_appbar.dart';
import 'package:fresh/widget/custom_textButton.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/text_theme.dart';
import '../../../../../widget/car_bottom_widget.dart';
import '../../../../widget/common_top_title.dart';
import '../../../provider/valeting_booking_provider.dart';

class ExtraServicePage extends StatefulWidget {
  const ExtraServicePage({super.key});

  @override
  State<ExtraServicePage> createState() => _ExtraServicePageState();
}

class _ExtraServicePageState extends State<ExtraServicePage> {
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
                      CommonTextButton(
                        margin: EdgeInsets.all(16),
                        onTap: () {
                          value.setCurrentCar();
                          value.navigateToSummeryPage(context);
                        },
                        borderColor: AppColors.blue00,

                        text: 'Proceed to overview',
                        textColor: AppColors.white,
                        backgroundColor: AppColors.blue00,
                      ),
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
    List exteriorService = ["Dog Hair Remoal", "Dog Hair Remoal", "Dog Hair Remoal"];
    List interiorService = ["Saftey Check", "Dog Hair Remoal", "Dog Hair Remoal"];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonBackButton(),
            CommonTopTitle("3. Select Extra Options"),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Divider(color: AppColors.greyEA),
            ),
            commonLabel("Interior:"),
            ListView.builder(
              padding: EdgeInsets.only(bottom: 32),
              shrinkWrap: true,
              itemCount: 3,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Consumer<ValetingBookingProvider>(
                  builder:
                      (context, value, child) => RadioButton(
                        popularIndexes: [0],
                        text: interiorService[index],
                        size: size,
                        index: index,
                        onToggle: value.toggleInteriorExtraService,
                        selectedIndexes: value.interiorExtraService,
                      ),
                );
              },
            ),
            commonLabel("Exterior:"),
            ListView.builder(
              padding: EdgeInsets.only(bottom: 0),
              shrinkWrap: true,
              itemCount: 3,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Consumer<ValetingBookingProvider>(
                  builder:
                      (context, value, child) => RadioButton(
                        size: size,
                        index: index,
                        onToggle: value.toggleExteriorExtraService,
                        selectedIndexes: value.exteriorExtraService,
                        text: exteriorService[index],
                      ),
                );
              },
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
