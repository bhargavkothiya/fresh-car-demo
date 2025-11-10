import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/postcode_page/presentation/pages/postcode_page.dart';
import 'package:provider/provider.dart';

import 'features/valeting_booking/provider/valeting_booking_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ValetingBookingProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PostcodePage());
  }
}
