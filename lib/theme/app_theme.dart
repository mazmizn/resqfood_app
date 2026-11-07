import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFFFB601A);
  static const secondary = Color(0xFF282828);
  static const success = Color(0xFF07C271);
  static const warning = Color(0xFFFFCC01);
  static const info = Color(0xFF0163F8);
  static const background = Color(0xFFF9F9F9);
  static const border = Color(0xFFE7E7E7);
  static const muted = Color(0xFF7A7A7A);
  static const pdfBackground = Color(0xFFF3F3F3);
  static const pdfText = Color(0xFF282828);
  static const pdfMuted = Color(0xFF8A8A8A);
  static const pdfBorder = Color(0xFFE1E1E1);
  static const pdfOrange = Color(0xFFFF5B1A);
}

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.pdfBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: Colors.white,
        ),
        fontFamily: 'Arial',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      );
}
