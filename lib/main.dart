import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'feature/home/truck_details_screen.dart';
import 'feature/home/truck_provider.dart';
import 'feature/profile/profile_provider.dart';
import 'feature/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TruckProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (context) => CommentProvider(),)
      ],
      child: const TruckBiteApp(),
    ),
  );
}

class TruckBiteApp extends StatelessWidget {
  const TruckBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TruckBite',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
