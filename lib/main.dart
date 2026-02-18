import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:control_gastos/core/constants/app_constants.dart';
import 'package:control_gastos/core/theme/app_theme.dart';
import 'package:control_gastos/data/services/database_service.dart';
import 'package:control_gastos/presentation/providers/transaction_provider.dart';
import 'package:control_gastos/presentation/providers/category_provider.dart';
import 'package:control_gastos/presentation/providers/budget_provider.dart';
import 'package:control_gastos/presentation/screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService().init();
  runApp(const ControlGastosApp());
}

class ControlGastosApp extends StatelessWidget {
  const ControlGastosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TransactionProvider()..loadTransactions()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()..loadCategories()),
        ChangeNotifierProvider(create: (_) => BudgetProvider()..loadBudgets()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainScreen(),
      ),
    );
  }
}
