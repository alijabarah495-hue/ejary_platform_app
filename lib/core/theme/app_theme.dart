import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF0F2A4A);
  static const amber = Color(0xFFF59E0B);

  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF4F6FA),
    cardColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: navy, secondary: amber, brightness: Brightness.light),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF091526),
    cardColor: const Color(0xFF10223A),
    colorScheme: ColorScheme.fromSeed(seedColor: amber, secondary: navy, brightness: Brightness.dark),
  );
}
