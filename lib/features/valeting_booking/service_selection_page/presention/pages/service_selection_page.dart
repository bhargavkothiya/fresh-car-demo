import 'package:flutter/material.dart';
import 'package:fresh/core/constants/app_colors.dart';
import 'package:fresh/core/constants/app_images.dart';
import 'package:fresh/features/valeting_booking/service_selection_page/presention/pages/category_screen.dart';
import 'package:fresh/widget/car_bottom_widget.dart';
import 'package:fresh/widget/common_appbar.dart';
import 'package:fresh/widget/common_tab_button.dart';
import 'package:provider/provider.dart';

import '../../../provider/valeting_booking_provider.dart';
import 'detailing_package_screen.dart';

class ServiceSelectionPage extends StatefulWidget {
  int? index = 0;

  ServiceSelectionPage({this.index, super.key});

  @override
  _ServiceSelectionPageState createState() => _ServiceSelectionPageState();
}

class _ServiceSelectionPageState extends State<ServiceSelectionPage> with TickerProviderStateMixin {
  late TabController tabController;
  late DraggableScrollableController _bottomSheetController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    _bottomSheetController = DraggableScrollableController();
    tabController.addListener(() {
      if (tabController.indexIsChanging) {
        context.read<ValetingBookingProvider>().setServiceIndex(tabController.index);
      }
    });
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
          // CarModel currentCar = value.carsList[widget.index!];
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap:
                value.carBottomSheetExtent > 0.08
                    ? () {
                      value.collapseBottomSheet(_bottomSheetController);
                    }
                    : null,
            child: Stack(
              children: [
                Column(children: [CommonAppbar(), body(size, value)]),

                if (value.carBottomSheetExtent > 0.08)
                  AnimatedOpacity(
                    opacity: ((value.carBottomSheetExtent - 0.10) * 2.5).clamp(0.0, 1.0),
                    duration: Duration(milliseconds: 50),
                    child: Container(color: Color(0xff101828).withValues(alpha: 0.7)),
                  )
                else
                  SizedBox(),
                CarBottomWidget(
                  size: size,
                  controller: _bottomSheetController,
                  onSheetSizeChanged: (size) {
                    value.setCarBottomSheetSize(size);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget body(Size size, ValetingBookingProvider value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            TabBar(
              labelPadding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              controller: tabController,
              overlayColor: WidgetStateProperty.resolveWith<Color?>(
                (states) => states.contains(WidgetState.pressed) ? AppColors.white : null,
              ),
              indicator: BoxDecoration(border: Border.all(color: Colors.transparent)),
              dividerColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(vertical: 10),
              tabs: [
                ServiceTab(
                  index: 0,
                  onTap: () {
                    tabController.animateTo(0);
                    value.setServiceIndex(0);
                    value.setCurrentCar();
                  },
                  buttonText: "Valeting",
                  image: AppImages.valetingDropIcon,
                ),
                ServiceTab(
                  index: 1,
                  onTap: () {
                    tabController.animateTo(1);
                    value.setServiceIndex(1);
                    value.setCurrentCar();
                  },
                  buttonText: "Detailing",
                  image: AppImages.detailingStarIcon,
                ),
              ],
            ),
            Divider(color: AppColors.greyDO),
            Expanded(
              child: TabBarView(
                controller: tabController,
                physics: NeverScrollableScrollPhysics(),
                children: [CategoryScreen(size: size), DetailingPackageScreen(size: size)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
