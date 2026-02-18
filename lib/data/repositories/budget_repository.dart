import 'package:control_gastos/data/models/budget_model.dart';
import 'package:control_gastos/data/services/database_service.dart';
import 'package:uuid/uuid.dart';

class BudgetRepository {
  final DatabaseService _db = DatabaseService();
  final _uuid = const Uuid();

  List<BudgetModel> getAllBudgets() {
    return _db.budgetsBox.values.toList();
  }

  List<BudgetModel> getBudgetsByMonth(int month, int year) {
    return _db.budgetsBox.values
        .where((b) => b.month == month && b.year == year)
        .toList();
  }

  BudgetModel? getBudgetByCategory(String category, int month, int year) {
    try {
      return _db.budgetsBox.values.firstWhere(
        (b) => b.category == category && b.month == month && b.year == year,
      );
    } catch (_) {
      return null;
    }
  }

  Future<BudgetModel> addBudget({
    required String category,
    required double limit,
    required int month,
    required int year,
  }) async {
    final budget = BudgetModel(
      id: _uuid.v4(),
      category: category,
      limit: limit,
      month: month,
      year: year,
    );
    await _db.budgetsBox.put(budget.id, budget);
    return budget;
  }

  Future<void> updateBudget(BudgetModel budget) async {
    await _db.budgetsBox.put(budget.id, budget);
  }

  Future<void> deleteBudget(String id) async {
    await _db.budgetsBox.delete(id);
  }

  Future<void> deleteBudgetByCategory(String category, int month, int year) async {
    final budgets = _db.budgetsBox.values.where(
      (b) => b.category == category && b.month == month && b.year == year,
    );
    for (var budget in budgets) {
      await _db.budgetsBox.delete(budget.id);
    }
  }
}
