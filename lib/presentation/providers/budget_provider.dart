import 'package:flutter/foundation.dart';
import 'package:control_gastos/data/models/budget_model.dart';
import 'package:control_gastos/data/repositories/budget_repository.dart';

class BudgetProvider extends ChangeNotifier {
  final BudgetRepository _repository = BudgetRepository();
  
  List<BudgetModel> _budgets = [];
  bool _isLoading = false;
  String? _error;

  List<BudgetModel> get budgets => _budgets;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void loadBudgets({int? month, int? year}) {
    _isLoading = true;
    _error = null;
    notifyListeners();

    if (month != null && year != null) {
      _budgets = _repository.getBudgetsByMonth(month, year);
    } else {
      _budgets = _repository.getAllBudgets();
    }

    _isLoading = false;
    notifyListeners();
  }

  BudgetModel? getBudgetByCategory(String category, int month, int year) {
    return _repository.getBudgetByCategory(category, month, year);
  }

  double getBudgetLimit(String category, int month, int year) {
    final budget = getBudgetByCategory(category, month, year);
    return budget?.limit ?? 0;
  }

  double getBudgetUsage(String category, int month, int year, Map<String, double> expenses) {
    return expenses[category] ?? 0;
  }

  double getBudgetPercentage(String category, int month, int year, Map<String, double> expenses) {
    final limit = getBudgetLimit(category, month, year);
    if (limit == 0) return 0;
    final usage = getBudgetUsage(category, month, year, expenses);
    return (usage / limit) * 100;
  }

  bool isBudgetExceeded(String category, int month, int year, Map<String, double> expenses) {
    return getBudgetPercentage(category, month, year, expenses) >= 100;
  }

  bool isBudgetWarning(String category, int month, int year, Map<String, double> expenses) {
    final percentage = getBudgetPercentage(category, month, year, expenses);
    return percentage >= 80 && percentage < 100;
  }

  List<String> getExceededCategories(int month, int year, Map<String, double> expenses) {
    return _budgets
        .where((b) => b.month == month && b.year == year)
        .where((b) => isBudgetExceeded(b.category, month, year, expenses))
        .map((b) => b.category)
        .toList();
  }

  List<String> getWarningCategories(int month, int year, Map<String, double> expenses) {
    return _budgets
        .where((b) => b.month == month && b.year == year)
        .where((b) => isBudgetWarning(b.category, month, year, expenses))
        .map((b) => b.category)
        .toList();
  }

  Future<void> addBudget({
    required String category,
    required double limit,
    required int month,
    required int year,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.addBudget(
        category: category,
        limit: limit,
        month: month,
        year: year,
      );
      loadBudgets(month: month, year: year);
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateBudget(BudgetModel budget) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.updateBudget(budget);
      loadBudgets(month: budget.month, year: budget.year);
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteBudget(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.deleteBudget(id);
      loadBudgets();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteBudgetByCategory(String category, int month, int year) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.deleteBudgetByCategory(category, month, year);
      loadBudgets(month: month, year: year);
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}
