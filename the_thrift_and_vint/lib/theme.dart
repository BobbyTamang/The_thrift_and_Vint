import 'package:flutter/material.dart';

/// App colours using Flutter's built-in named colours.
class AppColors {
  static final background = Colors.lightBlue.shade100; // page background
  static const field = Colors.white70; // grey input boxes
  static const text = Colors.black87;
  static const muted = Colors.black54;
  static const divider = Colors.black12;
  static const rust = Colors.brown; // headings / small links
  static const orange = Colors.deepOrange; // main buttons
  static const error = Colors.red;
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.orange,
        primary: AppColors.orange,
        surface: AppColors.background,
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
      ),
    );
  }

  /// Serif font for "The Thrift & Vint" and big headings.
  static TextStyle brand({double size = 24, Color? color}) => TextStyle(
    fontFamily: 'Georgia',
    fontFamilyFallback: const ['Times New Roman', 'serif'],
    fontSize: size,
    color: color ?? AppColors.text,
  );
}
