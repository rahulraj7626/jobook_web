import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';

/// Centralized Material theme configuration for Jobook Web.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.brandBlueLight,
      primary: AppColors.brandBlueMid,
      secondary: AppColors.accentOrange,
      surface: AppColors.surfaceWhite,
      error: AppColors.errorRed,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      cardTheme: CardThemeData(
        color: AppColors.surfaceWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.sectionBorderRadius,
          side: const BorderSide(
            color: AppColors.borderSubtle,
            width: AppSizes.borderWidth,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderSubtle,
        thickness: AppSizes.borderWidth,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.brandBlueMid,
          side: const BorderSide(
            color: AppColors.borderAccent,
            width: AppSizes.borderWidth,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.buttonBorderRadius,
          ),
        ),
      ),
    );
  }
}
