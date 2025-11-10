import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/valeting_select_page/presentation/pages/widget/category_horizontal_card.dart';
import 'package:fresh/features/valeting_booking/valeting_select_page/presentation/pages/widget/common_back_button.dart';
import 'package:fresh/features/valeting_booking/valeting_select_page/presentation/pages/widget/common_title.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../widget/car_bottom_widget.dart';
import '../../../../../widget/common_appbar.dart';
import '../../../provider/valeting_booking_provider.dart';
import '../../../service_selection_page/presention/pages/widget/package_card.dart';

class CategoryPackageScreen extends StatefulWidget {
  final int index;

  const CategoryPackageScreen({super.key, required this.index});

  @override
  State<CategoryPackageScreen> createState() => _CategoryPackageScreenState();
}

class _CategoryPackageScreenState extends State<CategoryPackageScreen> {
  late DraggableScrollableController _bottomSheetController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _bottomSheetController = DraggableScrollableController();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _bottomSheetController.dispose();
    _scrollController.dispose();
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
                Column(children: [CommonAppbar(), body(size, value)]),
                if (value.carBottomSheetExtent > 0.11)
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
            CommonBackButton(),
            CategoryHorizontalCard(size: size),
            Divider(color: AppColors.greyEA),
            CommonTitle(titleText: "2. Cleaning Package:"),
            SizedBox(
              height: size.height * 0.62,
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification is ScrollEndNotification) {
                    final itemWidth = size.width * 0.66;
                    final middleOffset = _scrollController.offset + (size.width / 2);
                    final index = (middleOffset / itemWidth).floor();

                    final clampedIndex = index.clamp(0, 5); // restrict index range

                    Provider.of<ValetingBookingProvider>(
                      context,
                      listen: false,
                    ).setPackageTypeIndex(clampedIndex);

                    return true;
                  }
                  return false;
                },
                child: ListView.builder(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(top: 0, bottom: 80),
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return Consumer<ValetingBookingProvider>(
                      builder: (context, value, child) {
                        return PackageCard(
                          size: size,
                          index: index,
                          isFullPackage: index != 0,
                          packageType: index == 0 ? "Mini" : "Full",
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
