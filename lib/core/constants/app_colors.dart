import 'package:flutter/material.dart';

/// Centralized Jobook brand palette and surface colors.
abstract final class AppColors {
  // Brand primary blues sampled from assets/icons/app_icon.png & banner_logo_blue.png
  static const Color brandBlueLight = Color(0xFF236AE3);
  static const Color brandBlueMid = Color(0xFF2040B7);
  static const Color brandBlueDeep = Color(0xFF1D1994);
  static const Color brandWordmarkBlue = Color(0xFF0A60F4);

  // Brand warm accents sampled from the orange-gold 'B' mark
  static const Color accentGold = Color(0xFFFDE002);
  static const Color accentOrange = Color(0xFFFF7A00);
  static const Color accentCoral = Color(0xFFFF3D00);

  // Neutrals and surfaces
  static const Color backgroundLight = Color(0xFFF6F8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFEEF4FF);
  static const Color badgeBackground = Color(0xFFFFF4E5);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color borderAccent = Color(0xFFC7DAFF);

  // Text colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);
  static const Color textOnBrand = Color(0xFFFFFFFF);

  // Status colors
  static const Color errorRed = Color(0xFFDC2626);
  static const Color errorSurface = Color(0xFFFEF2F2);

  // Shadows
  static const Color shadowSoft = Color(0x140F172A);
  static const Color shadowBrand = Color(0x281D1994);
}
