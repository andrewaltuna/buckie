import 'package:expense_tracker/feature/transactions/data/local/transaction_local_source.dart';
import 'package:expense_tracker/feature/transactions/data/model/entity/transaction.dart';
import 'package:expense_tracker/feature/transactions/data/model/entity/transaction_month.dart';
import 'package:expense_tracker/feature/transactions/data/model/input/create_transaction_input.dart';
import 'package:expense_tracker/feature/transactions/data/model/input/update_transaction_input.dart';
import 'package:expense_tracker/feature/transactions/data/model/transaction_typedefs.dart';
import 'package:expense_tracker/feature/transactions/data/repository/transaction_repository_interface.dart';
import 'package:flutter/material.dart';

class TransactionRepository implements TransactionRepositoryInterface {
  const TransactionRepository(this._localSource);

  final TransactionLocalSource _localSource;

  @override
  Stream<TransactionStreamOutput> get transactionsStream =>
      _localSource.transactionsStream;

  @override
  Future<Transaction> createTransaction(CreateTransactionInput input) {
    return _localSource.createTransaction(input);
  }

  @override
  Future<void> deleteTransaction(int id) {
    return _localSource.deleteTransaction(id);
  }

  @override
  Future<Transaction> getTransaction(int id) {
    return _localSource.getTransaction(id);
  }

  @override
  Future<List<Transaction>> getTransactions({
    TransactionMonth? month,
    int? limit,
  }) {
    return _localSource.getTransactions(month: month, limit: limit);
  }

  @override
  Future<List<Transaction>> getTransactionsByDateRange(
    DateTimeRange dateRange,
  ) {
    return _localSource.getTransactionsByDateRange(dateRange);
  }

  @override
  Future<Transaction> updateTransaction(UpdateTransactionInput input) {
    return _localSource.updateTransaction(input);
  }
}
