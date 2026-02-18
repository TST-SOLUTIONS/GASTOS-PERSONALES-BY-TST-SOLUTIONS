import 'package:flutter/material.dart';
import 'package:control_gastos/data/models/category_model.dart';

class AppColors {
  static const Color primary = Color(0xFF1E3A5F);
  static const Color secondary = Color(0xFF00BFA5);
  static const Color income = Color(0xFF4CAF50);
  static const Color expense = Color(0xFFF44336);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color warning = Color(0xFFFF9800);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2C2C2C);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
  static const Color darkDivider = Color(0xFF3C3C3C);
}

class AppConstants {
  static const String appName = 'Control Gastos Personales';
  static const String appNameShort = 'Control Gastos';
  static const String companyName = 'TST Solutions';
  
  static const String websiteUrl = 'https://tst-solutions.netlify.app/';
  static const String facebookUrl = 'https://www.facebook.com/tstsolutionsecuador/';
  static const String twitterUrl = 'https://x.com/SolutionsT95698';
  static const String whatsappNumber = '+593 99 796 2747';
  
  static const String transactionsBox = 'transactions';
  static const String categoriesBox = 'categories';
  static const String budgetsBox = 'budgets';
  static const String settingsBox = 'settings';
}

class DefaultCategories {
  static List<CategoryModel> get expenseCategories => [
    CategoryModel(
      id: 'food',
      name: 'Alimentación',
      iconCodePoint: Icons.restaurant.codePoint,
      colorValue: 0xFFFF5722,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'transport',
      name: 'Transporte',
      iconCodePoint: Icons.directions_car.codePoint,
      colorValue: 0xFF2196F3,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'entertainment',
      name: 'Entretenimiento',
      iconCodePoint: Icons.movie.codePoint,
      colorValue: 0xFF9C27B0,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'shopping',
      name: 'Compras',
      iconCodePoint: Icons.shopping_bag.codePoint,
      colorValue: 0xFFE91E63,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'bills',
      name: 'Facturas',
      iconCodePoint: Icons.receipt_long.codePoint,
      colorValue: 0xFF607D8B,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'health',
      name: 'Salud',
      iconCodePoint: Icons.local_hospital.codePoint,
      colorValue: 0xFFF44336,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'education',
      name: 'Educación',
      iconCodePoint: Icons.school.codePoint,
      colorValue: 0xFF3F51B5,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'home',
      name: 'Hogar',
      iconCodePoint: Icons.home.codePoint,
      colorValue: 0xFF795548,
      isDefault: true,
      isIncome: false,
    ),
    CategoryModel(
      id: 'other_expense',
      name: 'Otros',
      iconCodePoint: Icons.more_horiz.codePoint,
      colorValue: 0xFF9E9E9E,
      isDefault: true,
      isIncome: false,
    ),
  ];

  static List<CategoryModel> get incomeCategories => [
    CategoryModel(
      id: 'salary',
      name: 'Salario',
      iconCodePoint: Icons.work.codePoint,
      colorValue: 0xFF4CAF50,
      isDefault: true,
      isIncome: true,
    ),
    CategoryModel(
      id: 'freelance',
      name: 'Freelance',
      iconCodePoint: Icons.laptop_mac.codePoint,
      colorValue: 0xFF00BCD4,
      isDefault: true,
      isIncome: true,
    ),
    CategoryModel(
      id: 'investment',
      name: 'Inversiones',
      iconCodePoint: Icons.trending_up.codePoint,
      colorValue: 0xFF8BC34A,
      isDefault: true,
      isIncome: true,
    ),
    CategoryModel(
      id: 'gift',
      name: 'Regalo',
      iconCodePoint: Icons.card_giftcard.codePoint,
      colorValue: 0xFFFF9800,
      isDefault: true,
      isIncome: true,
    ),
    CategoryModel(
      id: 'other_income',
      name: 'Otros',
      iconCodePoint: Icons.more_horiz.codePoint,
      colorValue: 0xFF9E9E9E,
      isDefault: true,
      isIncome: true,
    ),
  ];

  static List<CategoryModel> get allCategories => [
    ...expenseCategories,
    ...incomeCategories,
  ];
}
