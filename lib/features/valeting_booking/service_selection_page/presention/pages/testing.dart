// import 'package:flutter/material.dart';
// import 'package:fresh/core/constants/app_colors.dart';
// import 'package:fresh/core/constants/app_images.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../../core/theme/text_theme.dart';
// import '../../../../../widget/car_bottom_widget.dart';
// import '../../../../../widget/common_appbar.dart';
// import '../../../provider/valeting_booking_provider.dart';
//
// class Testing extends StatefulWidget {
//   final int index;
//
//   const Testing({super.key, required this.index});
//
//   @override
//   State<Testing> createState() => _TestingState();
// }
//
// class _TestingState extends State<Testing> {
//   late DraggableScrollableController _bottomSheetController;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _bottomSheetController = DraggableScrollableController();
//   }
//
//   @override
//   void dispose() {
//     _bottomSheetController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Consumer<ValetingBookingProvider>(
//         builder: (context, value, _) {
//           return GestureDetector(
//             behavior: HitTestBehavior.translucent,
//             onTap:
//                 value.carBottomSheetExtent > 0.11
//                     ? () {
//                       value.collapseBottomSheet(_bottomSheetController);
//                     }
//                     : null,
//             child: Stack(
//               children: [
//                 Column(children: [CommonAppbar(), body(size, value)]),
//                 if (value.carBottomSheetExtent > 0.11)
//                   AnimatedOpacity(
//                     opacity: ((value.carBottomSheetExtent - 0.10) * 2.5).clamp(0.0, 1.0),
//                     duration: Duration(milliseconds: 50),
//                     child: Container(color: Color(0xff101828).withValues(alpha: 0.7)),
//                   )
//                 else
//                   SizedBox(),
//
//                 CarBottomWidget(
//                   size: size,
//                   controller: _bottomSheetController,
//                   onSheetSizeChanged: (size) {
//                     value.setCarBottomSheetSize(size);
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget body(Size size, ValetingBookingProvider value) {
//     return SizedBox(
//       height: size.height * 0.095,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//
//         padding: EdgeInsets.all(8),
//         itemCount: 3,
//         itemBuilder: (context, index) {
//           String image = index == 2 ? AppImages.interiorServiceIcon : AppImages.exteriorServiceIcon;
//           String text = index == 2 ? "Exterior" : "Interior";
//           return Consumer<ValetingBookingProvider>(
//             builder:
//                 (context, value, child) => GestureDetector(
//                   onTap: () {
//                     value.setCleaningTypeIndex(index);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => Testing(index: index)),
//                     );
//                   },
//                   child: Container(
//                     margin: EdgeInsets.only(right: 10),
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Color(0xff36BFFA)),
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 20, right: 20),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           if (index == 0) ...[
//                             Image.asset(AppImages.interiorServiceIcon, height: 24, width: 24),
//                             SizedBox(width: 8),
//                           ],
//                           Image.asset(image, height: 24, width: 24),
//                           SizedBox(width: 16),
//                           Text(
//                             text,
//                             style: AppTypography.titleLarge.copyWith(
//                               color: AppColors.blue0B,
//                               fontSize: 18,
//                             ),
//                           ),
//                           Text(
//                             index == 0 ? " & Exterior" : "",
//                             style: AppTypography.titleLarge.copyWith(
//                               color: AppColors.blue0B,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//           );
//         },
//       ),
//     );
//   }
// }
