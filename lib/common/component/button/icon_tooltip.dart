import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:super_tooltip/super_tooltip.dart';

class IconTooltip extends StatelessWidget {
  const IconTooltip({
    required this.icon,
    required this.content,
    this.size,
    super.key,
  });

  factory IconTooltip.info({
    required Widget content,
    double? size,
  }) {
    return IconTooltip(
      icon: Icons.info_outlined,
      content: content,
      size: size,
    );
  }

  final IconData icon;
  final double? size;
  final Widget content;

  @override
  Widget build(BuildContext context) {
    return SuperTooltip(
      backgroundColor: AppColors.defaultBackground,
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: content,
      ),
      child: Icon(
        icon,
        color: AppColors.accent,
        size: size ?? 20,
      ),
    );
  }
}
