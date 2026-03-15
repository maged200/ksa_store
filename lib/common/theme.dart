import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00BCD4); // Cyan
  static const Color accent = Color(0xFFFF9800); // Orange
  static const Color background = Color(0xFF18191A); // Dark background
  static const Color card = Color(0xFF23272A); // Card background
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color button = Color(0xFFEF6C00); // Deep Orange
  static const Color filterIcon = Colors.white;
  static const Color countryTag = Color(0xFF009688); // Teal
  static const Color navSelected = Color(0xFF00BCD4); // Cyan
  static const Color navUnselected = Colors.white;
  static const Color transparent = Colors.transparent;
}

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  primaryColor: AppColors.primary,
  colorScheme: ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.accent,
    background: AppColors.background,
    surface: AppColors.card,
  ),
  cardColor: AppColors.card,
  textTheme: TextTheme(
    titleLarge: TextStyle(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: TextStyle(color: AppColors.textPrimary),
    bodyMedium: TextStyle(color: AppColors.textSecondary),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.background,
    iconTheme: IconThemeData(color: AppColors.textPrimary),
    titleTextStyle: TextStyle(
      color: AppColors.textPrimary,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.card,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(color: AppColors.textSecondary),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.button,
      foregroundColor: AppColors.textPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.background,
    selectedItemColor: AppColors.navSelected,
    unselectedItemColor: AppColors.navUnselected,
  ),
);
