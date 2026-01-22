part of 'analytics_view_model.dart';

sealed class AnalyticsEvent extends Equatable {
  const AnalyticsEvent();

  @override
  List<Object?> get props => [];
}

class AnalyticsDateFilterTypeUpdated extends AnalyticsEvent {
  const AnalyticsDateFilterTypeUpdated(this.dateFilterType);

  final DateFilterType dateFilterType;

  @override
  List<Object?> get props => [dateFilterType];
}

class AnalyticsDateRangeUpdated extends AnalyticsEvent {
  const AnalyticsDateRangeUpdated([this.dateRange]);

  final DateTimeRange? dateRange;

  @override
  List<Object?> get props => [dateRange];
}

class AnalyticsTransactionsRequested extends AnalyticsEvent {
  const AnalyticsTransactionsRequested();

  @override
  List<Object?> get props => [];
}
