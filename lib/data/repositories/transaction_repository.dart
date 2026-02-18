import 'package:control_gastos/data/models/transaction_model.dart';
import 'package:control_gastos/data/services/database_service.dart';
import 'package:uuid/uuid.dart';

class TransactionRepository {
  final DatabaseService _db = DatabaseService();
  final _uuid = const Uuid();

  List<TransactionModel> getAllTransactions() {
    return _db.transactionsBox.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  List<TransactionModel> getTransactionsByDateRange(DateTime start, DateTime end) {
    return getAllTransactions()
        .where((t) => t.date.isAfter(start.subtract(const Duration(days: 1))) && 
                      t.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  List<TransactionModel> getTransactionsByCategory(String category) {
    return getAllTransactions().where((t) => t.category == category).toList();
  }

  List<TransactionModel> getTransactionsByType(TransactionType type) {
    return getAllTransactions().where((t) => t.type == type).toList();
  }

  List<TransactionModel> getRecentTransactions({int limit = 5}) {
    final transactions = getAllTransactions();
    return transactions.take(limit).toList();
  }

  Future<TransactionModel> addTransaction({
    required double amount,
    required TransactionType type,
    required String category,
    required String description,
    required DateTime date,
  }) async {
    final transaction = TransactionModel(
      id: _uuid.v4(),
      amount: amount,
      type: type,
      category: category,
      description: description,
      date: date,
      createdAt: DateTime.now(),
    );
    await _db.transactionsBox.put(transaction.id, transaction);
    return transaction;
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await _db.transactionsBox.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    await _db.transactionsBox.delete(id);
  }

  double getTotalIncome() {
    return getAllTransactions()
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalExpenses() {
    return getAllTransactions()
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getBalance() {
    return getTotalIncome() - getTotalExpenses();
  }

  Map<String, double> getExpensesByCategory() {
    final transactions = getAllTransactions()
        .where((t) => t.type == TransactionType.expense);
    
    final Map<String, double> result = {};
    for (var t in transactions) {
      result[t.category] = (result[t.category] ?? 0) + t.amount;
    }
    return result;
  }

  Map<String, double> getIncomeByCategory() {
    final transactions = getAllTransactions()
        .where((t) => t.type == TransactionType.income);
    
    final Map<String, double> result = {};
    for (var t in transactions) {
      result[t.category] = (result[t.category] ?? 0) + t.amount;
    }
    return result;
  }

  List<TransactionModel> searchTransactions(String query) {
    final lowercaseQuery = query.toLowerCase();
    return getAllTransactions()
        .where((t) => t.description.toLowerCase().contains(lowercaseQuery) ||
                      t.category.toLowerCase().contains(lowercaseQuery))
        .toList();
  }
}
