import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/explore/presentation/home_screen.dart';

void runTwmApp() {
  runApp(const TwmApp());
}

class TwmApp extends StatelessWidget {
  const TwmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TWM — Travel With Me',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
