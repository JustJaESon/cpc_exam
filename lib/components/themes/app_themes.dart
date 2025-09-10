import 'package:cpc_exam/components/themes/app_colors.dart';
import 'package:flutter/material.dart';

ThemeData getLightThemeApplication() {
  return ThemeData(
    appBarTheme: const AppBarTheme(
      color: AppColors.backgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
    ),
    scaffoldBackgroundColor: AppColors.backgroundColor,
    colorScheme: ColorScheme(
      shadow: Color(0x0D523F69),
      primary: AppColors.primaryColor,
      onPrimary: AppColors.textColor,
      brightness: Brightness.light,
      secondary: AppColors.secondaryColor,
      onSecondary: AppColors.secondaryBackgroundColor,
      error: Colors.redAccent,
      onError: AppColors.textColor,
      surface: AppColors.backgroundColor,
      onSurface: AppColors.textColor,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: AppColors.textColor,
        fontFamily: 'Poppins',
      ),
      displayMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textColor,
      ),
    ),
  );
}
