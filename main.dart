
import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'screens/main_screen.dart';
import 'utils/app_styles.dart';

void main() {
  runApp(const TravelBookingApp());
}

class TravelBookingApp extends StatelessWidget {
  const TravelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fly & Stay',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppStyles.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppStyles.primary,
        ),
      ),

      home: const MainScreen(),

      onGenerateRoute: AppRoutes.generate,
    );
  }
}
