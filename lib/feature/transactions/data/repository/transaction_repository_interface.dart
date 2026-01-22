import 'package:expense_tracker/feature/transactions/data/model/entity/transaction.dart';
import 'package:expense_tracker/feature/transactions/data/model/entity/transaction_month.dart';
import 'package:expense_tracker/feature/transactions/data/model/input/create_transaction_input.dart';
import 'package:expense_tracker/feature/transactions/data/model/input/update_transaction_input.dart';
import 'package:expense_tracker/feature/transactions/data/model/transaction_typedefs.dart';
import 'package:flutter/material.dart';

abstract interface class TransactionRepositoryInterface {
  Stream<TransactionStreamOutput> get transactionsStream;

  Future<List<Transaction>> getTransactions({
    TransactionMonth? month,
    int? limit,
  });

  Future<List<Transaction>> getTransactionsByDateRange(DateTimeRange dateRange);

  Future<Transaction> getTransaction(int id);

  Future<Transaction> createTransaction(CreateTransactionInput input);

  Future<Transaction> updateTransaction(UpdateTransactionInput input);

  Future<void> deleteTransaction(int id);
}
