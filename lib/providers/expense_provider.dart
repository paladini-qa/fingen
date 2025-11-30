import 'package:flutter/foundation.dart';
import '../models/expense.dart';
import '../models/category.dart';
import '../models/payment.dart';
import '../models/payment_method.dart';

class ExpenseProvider with ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => List.unmodifiable(_expenses);

  double get totalBalance {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  void updateExpense(String id, Expense updatedExpense) {
    final index = _expenses.indexWhere((e) => e.id == id);
    if (index != -1) {
      _expenses[index] = updatedExpense;
      _expenses.sort((a, b) => b.date.compareTo(a.date));
      notifyListeners();
    }
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  Expense? getExpenseById(String id) {
    try {
      return _expenses.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  // Métodos para dashboard
  Map<Category, double> getExpensesByCategory() {
    final Map<Category, double> categoryMap = {};
    for (var expense in _expenses) {
      categoryMap[expense.category] =
          (categoryMap[expense.category] ?? 0) + expense.amount;
    }
    return categoryMap;
  }

  Map<String, double> getExpensesByMonth() {
    final Map<String, double> monthMap = {};
    for (var expense in _expenses) {
      final monthKey =
          '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}';
      monthMap[monthKey] = (monthMap[monthKey] ?? 0) + expense.amount;
    }
    return monthMap;
  }

  double getAverageMonthlyExpense() {
    if (_expenses.isEmpty) return 0.0;
    final monthMap = getExpensesByMonth();
    if (monthMap.isEmpty) return 0.0;
    final total = monthMap.values.fold(0.0, (sum, value) => sum + value);
    return total / monthMap.length;
  }

  double getMaxExpense() {
    if (_expenses.isEmpty) return 0.0;
    return _expenses.map((e) => e.amount).reduce((a, b) => a > b ? a : b);
  }

  int getTotalExpensesCount() {
    return _expenses.length;
  }
}


