import 'package:hive_flutter/hive_flutter.dart';
import 'package:control_gastos/data/models/models.dart';
import 'package:control_gastos/core/constants/app_constants.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  late Box<TransactionModel> _transactionsBox;
  late Box<CategoryModel> _categoriesBox;
  late Box<BudgetModel> _budgetsBox;

  Box<TransactionModel> get transactionsBox => _transactionsBox;
  Box<CategoryModel> get categoriesBox => _categoriesBox;
  Box<BudgetModel> get budgetsBox => _budgetsBox;

  Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(TransactionTypeAdapter());
    Hive.registerAdapter(TransactionModelAdapter());
    Hive.registerAdapter(CategoryModelAdapter());
    Hive.registerAdapter(BudgetModelAdapter());

    _transactionsBox = await Hive.openBox<TransactionModel>(AppConstants.transactionsBox);
    _categoriesBox = await Hive.openBox<CategoryModel>(AppConstants.categoriesBox);
    _budgetsBox = await Hive.openBox<BudgetModel>(AppConstants.budgetsBox);

    await _initDefaultCategories();
  }

  Future<void> _initDefaultCategories() async {
    if (_categoriesBox.isEmpty) {
      final defaultCategories = DefaultCategories.allCategories;
      for (var category in defaultCategories) {
        await _categoriesBox.put(category.id, category);
      }
    }
  }

  Future<void> close() async {
    await _transactionsBox.close();
    await _categoriesBox.close();
    await _budgetsBox.close();
  }
}
