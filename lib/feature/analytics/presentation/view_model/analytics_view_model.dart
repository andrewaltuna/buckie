import 'package:equatable/equatable.dart';
import 'package:expense_tracker/common/enum/view_model_status.dart';
import 'package:expense_tracker/feature/analytics/data/enums/date_filter_type.dart';
import 'package:expense_tracker/feature/transactions/data/model/entity/transaction.dart';
import 'package:expense_tracker/feature/transactions/data/model/entity/transaction_month.dart';
import 'package:expense_tracker/feature/transactions/data/repository/transaction_repository_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'analytics_event.dart';
part 'analytics_state.dart';

class AnalyticsViewModel extends Bloc<AnalyticsEvent, AnalyticsState> {
  AnalyticsViewModel(this._repository) : super(AnalyticsState.initial()) {
    on<AnalyticsDateFilterTypeUpdated>(_onDateFilterTypeUpdated);
    on<AnalyticsDateRangeUpdated>(_onDateRangeUpdated);
    on<AnalyticsTransactionsRequested>(_onTransactionsRequested);
  }

  final TransactionRepositoryInterface _repository;

  void _onDateFilterTypeUpdated(
    AnalyticsDateFilterTypeUpdated event,
    Emitter<AnalyticsState> emit,
  ) {
    emit(
      state.copyWith(
        selectedDateFilter: event.dateFilterType,
        dateRange: () => event.dateFilterType.dateRange,
      ),
    );

    if (event.dateFilterType.isCustom) return;

    add(const AnalyticsTransactionsRequested());
  }

  void _onDateRangeUpdated(
    AnalyticsDateRangeUpdated event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(state.copyWith(dateRange: () => event.dateRange));

    add(const AnalyticsTransactionsRequested());
  }

  Future<void> _onTransactionsRequested(
    AnalyticsTransactionsRequested event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(state.copyWith(status: ViewModelStatus.loading));

    final transactions = state.dateRange != null
        ? await _repository.getTransactionsByDateRange(state.dateRange!)
        : await _repository.getTransactions();

    emit(
      state.copyWith(
        status: ViewModelStatus.success,
        transactions: transactions,
      ),
    );
  }
}
