import 'package:flutter/material.dart';

class AppColors {
  static const Color navy = Color(0xFF102C49);
  static const Color blue = Color(0xFF397BBF);
  static const Color lightGray = Color(0xFFF2F6FA);
  static const Color softBlue = Color(0xFFDDE8F3);
  static const Color white = Color(0xFFFFFFFF);
  static const Color mutedText = Color(0xFF64748B);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: const ColorScheme.light(
        primary: AppColors.navy,
        secondary: AppColors.blue,
        surface: AppColors.white,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.navy,
      ),
      textTheme: const TextTheme().apply(
        fontFamily: 'Poppins',
        bodyColor: AppColors.navy,
        displayColor: AppColors.navy,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
        ),
      ),
    );
  }
}
