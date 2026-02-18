import 'package:flutter/foundation.dart';
import 'package:control_gastos/data/models/models.dart';
import 'package:control_gastos/data/repositories/transaction_repository.dart';

class TransactionProvider extends ChangeNotifier {
  final TransactionRepository _repository = TransactionRepository();
  
  List<TransactionModel> _transactions = [];
  bool _isLoading = false;
  String? _error;

  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  double get totalIncome => _repository.getTotalIncome();
  double get totalExpenses => _repository.getTotalExpenses();
  double get balance => _repository.getBalance();

  List<TransactionModel> get recentTransactions => 
      _repository.getRecentTransactions(limit: 5);

  Map<String, double> get expensesByCategory => _repository.getExpensesByCategory();
  Map<String, double> get incomeByCategory => _repository.getIncomeByCategory();

  void loadTransactions() {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _transactions = _repository.getAllTransactions();
      _isLoading = false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
    }
    notifyListeners();
  }

  List<TransactionModel> getTransactionsByDateRange(DateTime start, DateTime end) {
    return _repository.getTransactionsByDateRange(start, end);
  }

  List<TransactionModel> getTransactionsByCategory(String category) {
    return _repository.getTransactionsByCategory(category);
  }

  List<TransactionModel> getTransactionsByType(TransactionType type) {
    return _repository.getTransactionsByType(type);
  }

  List<TransactionModel> searchTransactions(String query) {
    return _repository.searchTransactions(query);
  }

  Future<void> addTransaction({
    required double amount,
    required TransactionType type,
    required String category,
    required String description,
    required DateTime date,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.addTransaction(
        amount: amount,
        type: type,
        category: category,
        description: description,
        date: date,
      );
      loadTransactions();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.updateTransaction(transaction);
      loadTransactions();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteTransaction(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.deleteTransaction(id);
      loadTransactions();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  double getTotalForMonth(int month, int year, TransactionType type) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 0);
    final transactions = _repository.getTransactionsByDateRange(start, end)
        .where((t) => t.type == type);
    return transactions.fold(0.0, (sum, t) => sum + t.amount);
  }

  Map<String, double> getExpensesByCategoryForMonth(int month, int year) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 0);
    final transactions = _repository.getTransactionsByDateRange(start, end)
        .where((t) => t.type == TransactionType.expense);
    
    final Map<String, double> result = {};
    for (var t in transactions) {
      result[t.category] = (result[t.category] ?? 0) + t.amount;
    }
    return result;
  }
}
