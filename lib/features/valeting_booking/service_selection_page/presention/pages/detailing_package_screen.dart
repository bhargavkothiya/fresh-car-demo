import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/service_selection_page/presention/pages/widget/package_card.dart';
import 'package:fresh/features/widget/common_top_title.dart';
import 'package:provider/provider.dart';

import '../../../provider/valeting_booking_provider.dart';

class DetailingPackageScreen extends StatefulWidget {
  final Size size;

  const DetailingPackageScreen({super.key, required this.size});

  @override
  State<DetailingPackageScreen> createState() => _DetailingPackageScreenState();
}

class _DetailingPackageScreenState extends State<DetailingPackageScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),

            child: CommonTopTitle("1.Detailing package:"),
          ),

          SizedBox(
            height: size.height * 0.57 + 60, // card height + margin space
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is ScrollEndNotification) {
                  final itemWidth = size.width * 0.63 + 12; // card width + margin
                  final middleOffset = _scrollController.offset + (size.width / 2);
                  final index = (middleOffset / itemWidth).floor();

                  final clampedIndex = index.clamp(0, 1); // restrict index range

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
    );
  }
}
