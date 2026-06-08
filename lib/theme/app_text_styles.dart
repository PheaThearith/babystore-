import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Shared text styles so screens don't redeclare the same `TextStyle`s.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle screenTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle cardTitle = TextStyle(fontWeight: FontWeight.bold);

  static const TextStyle muted = TextStyle(color: AppColors.textMuted);

  static const TextStyle price = TextStyle(
    color: AppColors.pinkDeep,
    fontWeight: FontWeight.bold,
    fontSize: 16,
  );

  static const TextStyle oldPrice = TextStyle(
    color: AppColors.textMuted,
    decoration: TextDecoration.lineThrough,
  );
}
