import 'package:flutter/foundation.dart';
import 'package:control_gastos/data/models/category_model.dart';
import 'package:control_gastos/data/repositories/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository _repository = CategoryRepository();
  
  List<CategoryModel> _categories = [];
  List<CategoryModel> _expenseCategories = [];
  List<CategoryModel> _incomeCategories = [];
  bool _isLoading = false;

  List<CategoryModel> get categories => _categories;
  List<CategoryModel> get expenseCategories => _expenseCategories;
  List<CategoryModel> get incomeCategories => _incomeCategories;
  bool get isLoading => _isLoading;

  void loadCategories() {
    _isLoading = true;
    notifyListeners();

    _categories = _repository.getAllCategories();
    _expenseCategories = _repository.getExpenseCategories();
    _incomeCategories = _repository.getIncomeCategories();

    _isLoading = false;
    notifyListeners();
  }

  CategoryModel? getCategoryById(String id) {
    return _repository.getCategoryById(id);
  }

  CategoryModel? getCategoryByName(String name) {
    try {
      return _categories.firstWhere((c) => c.name == name);
    } catch (_) {
      return null;
    }
  }

  Future<void> addCategory(CategoryModel category) async {
    _isLoading = true;
    notifyListeners();

    await _repository.addCategory(category);
    loadCategories();
  }

  Future<void> updateCategory(CategoryModel category) async {
    _isLoading = true;
    notifyListeners();

    await _repository.updateCategory(category);
    loadCategories();
  }

  Future<void> deleteCategory(String id) async {
    _isLoading = true;
    notifyListeners();

    await _repository.deleteCategory(id);
    loadCategories();
  }
}
