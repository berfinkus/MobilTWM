import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/explore/application/game_controller.dart';
import 'features/explore/presentation/home_screen.dart';

void runTwmApp() {
  runApp(const TwmApp());
}

class TwmApp extends StatefulWidget {
  const TwmApp({super.key});

  @override
  State<TwmApp> createState() => _TwmAppState();
}

class _TwmAppState extends State<TwmApp> {
  final _game = GameController();

  @override
  void dispose() {
    _game.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TWM — Travel With Me',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomeScreen(game: _game),
    );
  }
}
