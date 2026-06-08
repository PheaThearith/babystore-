import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Builds the [ThemeData] for the app. Mirrors the original inline theme.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Arial',
      scaffoldBackgroundColor: AppColors.scaffold,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.seed,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
      ),
    );
  }
}
