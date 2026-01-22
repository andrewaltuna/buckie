import 'package:expense_tracker/common/component/main_scaffold.dart';
import 'package:expense_tracker/common/di/service_locator.dart';
import 'package:expense_tracker/common/helper/formatter.dart';
import 'package:expense_tracker/common/theme/app_colors.dart';
import 'package:expense_tracker/feature/analytics/presentation/component/analytics_filters.dart';
import 'package:expense_tracker/feature/analytics/presentation/component/analytics_info_card.dart';
import 'package:expense_tracker/feature/analytics/presentation/view_model/analytics_view_model.dart';
import 'package:expense_tracker/feature/categories/presentation/helper/category_helper.dart';
import 'package:expense_tracker/feature/transactions/data/repository/transaction_repository_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';

class AnalyticsScreen extends HookWidget {
  const AnalyticsScreen({super.key});

  static const routeName = 'analytics';
  static const routePath = '/analytics';

  @override
  Widget build(BuildContext context) {
    final drawerNotifier = useState(true);

    return BlocProvider(
      create: (_) => AnalyticsViewModel(sl<TransactionRepositoryInterface>())
        ..add(const AnalyticsTransactionsRequested()),
      child: MainScaffold(
        title: 'Analytics',
        actions: [
          IconButton(
            onPressed: () => drawerNotifier.value = !drawerNotifier.value,
            icon: const Icon(Icons.filter_list, color: AppColors.accent),
          ),
        ],
        body: _Content(isDrawerOpen: drawerNotifier.value),
      ),
    );
  }
}

class _Content extends HookWidget {
  const _Content({
    required this.isDrawerOpen,
  });

  final bool isDrawerOpen;

  @override
  Widget build(BuildContext context) {
    final (
      transactions,
      totalSpent,
      avgDailyExpense,
    ) = context.select(
      (AnalyticsViewModel vm) => (
        vm.state.transactions,
        vm.state.totalExpense,
        vm.state.avgDailyExpense,
      ),
    );
    final categoryIds = transactions.map((txn) => txn.categoryId).toSet();
    final categories = categoryIds
        .map((id) => CategoryHelper.of(context).readCategoryWithId(id))
        .toList();

    return Column(
      children: [
        AnalyticsFilters(isDrawerOpen: isDrawerOpen),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _DateRangeDisplay(),
              const SizedBox(height: 12),
              AnalyticsInfoCard(
                label: 'Statistics',
                icon: Icons.bar_chart,
                rows: [
                  AnalyticsInfoData(
                    label: 'Total Expense',
                    value: Formatter.currency(totalSpent),
                  ),
                  AnalyticsInfoData(
                    label: 'Avg. Daily Expense',
                    value: Formatter.currency(avgDailyExpense),
                  ),
                  AnalyticsInfoData(
                    label: 'Avg. Budget Utilization',
                    value: Formatter.percentage(0.5),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DateRangeDisplay extends StatelessWidget {
  const _DateRangeDisplay();

  @override
  Widget build(BuildContext context) {
    final dateRange = context.select(
      (AnalyticsViewModel vm) => vm.state.dateRange,
    );

    return AnalyticsInfoCard(
      label: 'Date Range',
      description: _dateRangeLabel(dateRange),
      icon: Icons.date_range,
    );
  }

  String _dateRangeLabel(DateTimeRange? dateRange) {
    if (dateRange == null) {
      return 'None';
    }

    final DateFormat format = DateFormat('MMM d, yyyy');

    return '${format.format(dateRange.start)}  -  ${format.format(dateRange.end)}';
  }
}
