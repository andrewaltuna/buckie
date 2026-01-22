import 'package:expense_tracker/common/helper/date_helper.dart';
import 'package:expense_tracker/common/helper/formatter.dart';
import 'package:expense_tracker/common/theme/typography/app_text_styles.dart';
import 'package:expense_tracker/feature/analytics/presentation/component/analytics_info_card.dart';
import 'package:flutter/material.dart';

class DashboardAnalyticsCard extends StatelessWidget {
  const DashboardAnalyticsCard({
    required this.budget,
    required this.expense,
    required this.date,
    super.key,
  });

  final double budget;
  final double expense;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final isCurrentMonth = DateHelper.isCurrentMonth(date);
    final elapsedDays = date.day;
    final daysInMonth = DateHelper.daysInMonth(
      date.year,
      date.month,
    );
    final avgDailyExpense = expense / elapsedDays;
    final estDaysRemaining = (budget - expense) / avgDailyExpense;
    final remainingDays = daysInMonth - elapsedDays;
    final remaniningBudgetRatio = estDaysRemaining / elapsedDays;
    final idealAvgDailyExpense = budget / daysInMonth;

    return AnalyticsInfoCard(
      label: 'Monthly Analytics',
      icon: Icons.bar_chart,
      rows: [
        AnalyticsInfoData(
          label: 'Target Avg. Daily Expense',
          value: Formatter.decimal(idealAvgDailyExpense),
          tooltipContent: const Text(
            'The ideal daily expense to maintain in order to stay within your budget for the month.',
            style: AppTextStyles.bodyMedium,
          ),
        ),
        AnalyticsInfoData(
          label: 'Avg. Daily Expense',
          value: Formatter.decimal(avgDailyExpense),
          rating: remaniningBudgetRatio,
        ),
        if (isCurrentMonth) ...[
          AnalyticsInfoData(
            label: 'Actual Remaining Days',
            value: remainingDays.toString(),
          ),
          AnalyticsInfoData(
            label: 'Est. Remaining Days',
            value: Formatter.decimal(estDaysRemaining),
            rating: remaniningBudgetRatio,
            tooltipContent: RichText(
              text: const TextSpan(
                style: AppTextStyles.bodyMedium,
                children: [
                  TextSpan(
                    text:
                        'The estimated number of days remaining before you exceed your budget based on your current ',
                  ),
                  TextSpan(
                    text: ' Avg. Daily Expense',
                    style: AppTextStyles.titleSmall,
                  ),
                  TextSpan(
                    text: '.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
