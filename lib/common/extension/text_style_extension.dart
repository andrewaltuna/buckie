import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension TextStyleExtension on TextStyle {
  double get effectiveHeight {
    final painter = TextPainter(
      text: TextSpan(text: '', style: this),
      textDirection: TextDirection.ltr,
    )..layout();

    return painter.height;
  }

  TextStyle withColor(Color color) => copyWith(color: color);

  TextStyle get withAccentColor => copyWith(color: AppColors.accent);

  TextStyle withRatingColor(double t) {
    Color color;

    t = t.clamp(0, 1);

    if (t <= 0.5) {
      final normalized = t / 0.5;
      color =
          Color.lerp(AppColors.fontWarning, AppColors.fontPrimary, normalized)!;
    } else {
      final normalized = (t - 0.5) / 0.5;
      color = Color.lerp(AppColors.fontPrimary, AppColors.accent, normalized)!;
    }

    return copyWith(color: color);
  }
}
