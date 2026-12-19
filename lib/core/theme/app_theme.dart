import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const primary = Color(0xFF5A44C9);
  static const surface = Color(0xFFF7F6FC);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: Color(0xFF1E1A32),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}
