import 'package:expense_tracker/common/component/button/icon_tooltip.dart';
import 'package:expense_tracker/common/extension/text_style_extension.dart';
import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:expense_tracker/common/theme/typography/app_text_styles.dart';
import 'package:flutter/material.dart';

class AnalyticsInfoCard extends StatelessWidget {
  const AnalyticsInfoCard({
    required this.label,
    this.description,
    this.descriptionWidget,
    this.rows,
    this.icon,
    super.key,
  });

  final String label;
  final String? description;
  final Widget? descriptionWidget;
  final IconData? icon;
  final List<AnalyticsInfoData>? rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.widgetBackgroundSecondary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon!, color: AppColors.accent, size: 16),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          if (description != null)
            Text(
              description!,
              style: AppTextStyles.titleSmall,
            ),
          if (descriptionWidget != null) descriptionWidget!,
          if (rows != null) _InfoRows(rows!),
        ],
      ),
    );
  }
}

class _InfoRows extends StatelessWidget {
  const _InfoRows(this.rows);

  final List<AnalyticsInfoData> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in rows)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    row.label,
                    style: row.labelStyle ?? AppTextStyles.bodyMedium,
                  ),
                  if (row.tooltipContent != null) ...[
                    const SizedBox(width: 4),
                    IconTooltip.info(content: row.tooltipContent!, size: 16),
                  ],
                ],
              ),
              Text(
                row.value,
                style: (row.valueStyle ?? AppTextStyles.titleSmall)
                    .withRatingColor(row.rating),
              ),
            ],
          ),
      ],
    );
  }
}

class AnalyticsInfoData {
  const AnalyticsInfoData({
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
    this.rating = 0.5,
    this.tooltipContent,
  });

  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final double rating;
  final Widget? tooltipContent;
}
