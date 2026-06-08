import 'package:flutter/material.dart';

/// Central place for every colour used in the app.
/// Extracted from the original single-file `main.dart`.
class AppColors {
  AppColors._();

  // Brand / seed
  static const Color seed = Color(0xFFFFB6C1); // light pink
  static const Color primary = Color(0xFFFF9AA2); // coral pink
  static const Color secondary = Color(0xFFA8E6CF); // mint

  // Backgrounds
  static const Color scaffold = Color(0xFFFFFBF7); // warm cream
  static const Color surface = Colors.white;

  // Accents
  static const Color pinkSoft = Color(0xFFFFE1E8);
  static const Color pinkDeep = Color(0xFFFF7A8A);
  static const Color pinkBorder = Color(0xFFFFD6DD);

  // Pastel category / banner tints
  static const Color blueTint = Color(0xFFE3F2FD);
  static const Color greenTint = Color(0xFFE8F5E9);
  static const Color orangeTint = Color(0xFFFFF3E0);
  static const Color purpleTint = Color(0xFFEDE7F6);
  static const Color yellowTint = Color(0xFFFFF9C4);

  // Neutrals
  static const Color textPrimary = Colors.black87;
  static const Color textMuted = Colors.grey;
}
