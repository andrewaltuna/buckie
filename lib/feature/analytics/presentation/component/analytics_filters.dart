import 'package:expense_tracker/common/component/button/custom_ink_well.dart';
import 'package:expense_tracker/common/extension/date_time_extension.dart';
import 'package:expense_tracker/common/extension/text_style_extension.dart';
import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:expense_tracker/common/theme/app_theme_data.dart';
import 'package:expense_tracker/common/theme/typography/app_text_styles.dart';
import 'package:expense_tracker/feature/analytics/data/enums/date_filter_type.dart';
import 'package:expense_tracker/feature/analytics/presentation/view_model/analytics_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const _targetPadding = 12.0;
const _itemGap = 6.0;

class AnalyticsFilters extends StatelessWidget {
  const AnalyticsFilters({
    required this.isDrawerOpen,
    super.key,
  });

  final bool isDrawerOpen;

  void _onFilterTypeSelected(
    BuildContext context,
    DateFilterType type,
    DateTimeRange? dateRange,
  ) {
    if (type.isCustom) {
      _showDateRangePicker(
        context,
        dateRange,
      );

      return;
    }

    context
        .read<AnalyticsViewModel>()
        .add(AnalyticsDateFilterTypeUpdated(type));
  }

  void _showDateRangePicker(
    BuildContext context,
    DateTimeRange? dateRange,
  ) async {
    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().dateOnly,
      initialDateRange: dateRange,
      builder: (_, child) => Theme(
        data: AppThemeData.of(context).datePicker,
        child: child!,
      ),
    );

    if (result != null && context.mounted) {
      context.read<AnalyticsViewModel>()
        ..add(const AnalyticsDateFilterTypeUpdated(DateFilterType.custom))
        ..add(AnalyticsDateRangeUpdated(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final (
      selectedDateFilter,
      dateRange,
    ) = context.select(
      (AnalyticsViewModel vm) => (
        vm.state.selectedDateFilter,
        vm.state.dateRange,
      ),
    );

    return Column(
      children: [
        AnimatedAlign(
          alignment: Alignment.bottomCenter,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          heightFactor: isDrawerOpen ? 1 : 0,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: _targetPadding, bottom: 8),
            color: AppColors.widgetBackgroundPrimary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: _itemGap,
                    children: [
                      const SizedBox(width: _targetPadding - _itemGap),
                      ...DateFilterType.values.map(
                        (type) => Flexible(
                          child: _PillSelector(
                            label: type.label,
                            isSelected: type == selectedDateFilter,
                            onTap: () => _onFilterTypeSelected(
                              context,
                              type,
                              dateRange,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: _targetPadding - _itemGap),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          color: AppColors.widgetBackgroundPrimary,
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${isDrawerOpen ? 'Hide' : 'Show'} filters',
                style: AppTextStyles.titleExtraSmall,
              ),
              AnimatedRotation(
                duration: const Duration(milliseconds: 100),
                turns: isDrawerOpen ? 0.75 : 1.25,
                child: const Icon(
                  Icons.chevron_right,
                  color: AppColors.fontPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PillSelector extends StatelessWidget {
  const _PillSelector({
    required this.isSelected,
    required this.label,
    required this.onTap,
  });

  final bool isSelected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: onTap,
      child: CustomInkWell(
        color:
            isSelected ? AppColors.accent : AppColors.widgetBackgroundTertiary,
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 16,
        ),
        borderRadius: 50,
        child: Text(
          label,
          style: AppTextStyles.titleExtraSmall.withColor(
            isSelected ? AppColors.fontButtonPrimary : AppColors.fontPrimary,
          ),
        ),
      ),
    );
  }
}
