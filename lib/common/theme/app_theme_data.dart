import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppThemeData {
  const AppThemeData._(this._context);

  factory AppThemeData.of(BuildContext context) => AppThemeData._(context);

  final BuildContext _context;

  ThemeData get datePicker => Theme.of(_context).copyWith(
        colorScheme: ColorScheme.light(
          primary: AppColors.accent,
          onPrimary: AppColors.fontButtonPrimary,
          onSurface: AppColors.fontPrimary,
          surface: AppColors.widgetBackgroundPrimary,
          secondary: AppColors.accent.withValues(alpha: 0.2),
        ),
        scaffoldBackgroundColor: AppColors.defaultBackground,
      );
}
