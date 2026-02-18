import 'package:control_gastos/data/models/category_model.dart';
import 'package:control_gastos/data/services/database_service.dart';

class CategoryRepository {
  final DatabaseService _db = DatabaseService();

  List<CategoryModel> getAllCategories() {
    return _db.categoriesBox.values.toList();
  }

  List<CategoryModel> getExpenseCategories() {
    return _db.categoriesBox.values.where((c) => !c.isIncome).toList();
  }

  List<CategoryModel> getIncomeCategories() {
    return _db.categoriesBox.values.where((c) => c.isIncome).toList();
  }

  CategoryModel? getCategoryById(String id) {
    return _db.categoriesBox.get(id);
  }

  Future<void> addCategory(CategoryModel category) async {
    await _db.categoriesBox.put(category.id, category);
  }

  Future<void> updateCategory(CategoryModel category) async {
    await _db.categoriesBox.put(category.id, category);
  }

  Future<void> deleteCategory(String id) async {
    await _db.categoriesBox.delete(id);
  }
}
