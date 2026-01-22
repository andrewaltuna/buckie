part of 'analytics_view_model.dart';

class AnalyticsState extends Equatable {
  const AnalyticsState({
    this.status = ViewModelStatus.initial,
    this.transactions = const [],
    this.dateRange,
    this.selectedDateFilter = DateFilterType.pastWeek,
  });

  factory AnalyticsState.initial() {
    return AnalyticsState(
      dateRange: DateFilterType.pastWeek.dateRange,
    );
  }

  final ViewModelStatus status;
  final List<Transaction> transactions;
  final DateTimeRange? dateRange;
  final DateFilterType selectedDateFilter;

  AnalyticsState copyWith({
    ViewModelStatus? status,
    List<Transaction>? transactions,
    ValueGetter<DateTimeRange?>? dateRange,
    DateFilterType? selectedDateFilter,
  }) {
    return AnalyticsState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      dateRange: dateRange != null ? dateRange() : this.dateRange,
      selectedDateFilter: selectedDateFilter ?? this.selectedDateFilter,
    );
  }

  double get totalExpense =>
      transactions.fold(0, (sum, transaction) => sum + transaction.amount);

  double get avgDailyExpense =>
      dateRange != null ? totalExpense / dateRange!.duration.inDays : 0;

  Set<TransactionMonth> get includedMonths {
    if (transactions.isEmpty) return {};

    return transactions.map((transaction) => transaction.month).toSet();
  }

  @override
  List<Object?> get props => [
        status,
        transactions,
        dateRange,
        selectedDateFilter,
      ];
}
