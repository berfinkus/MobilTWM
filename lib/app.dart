import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/quiz/presentation/twm_quiz_screen.dart';

void runTwmApp() {
  runApp(const TwmApp());
}

class TwmApp extends StatefulWidget {
  const TwmApp({super.key});

  @override
  State<TwmApp> createState() => _TwmAppState();
}

class _TwmAppState extends State<TwmApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TWM — Türkiye ile Öğren',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const TwmQuizScreen(),
    );
  }
}
