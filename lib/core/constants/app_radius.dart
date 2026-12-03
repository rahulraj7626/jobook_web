import 'package:flutter/material.dart';

/// Centralized border radius constants.
abstract final class AppRadius {
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double pill = 999.0;

  static final BorderRadius cardBorderRadius = BorderRadius.circular(lg);
  static final BorderRadius sectionBorderRadius = BorderRadius.circular(md);
  static final BorderRadius buttonBorderRadius = BorderRadius.circular(sm);
  static final BorderRadius badgeBorderRadius = BorderRadius.circular(pill);
}
