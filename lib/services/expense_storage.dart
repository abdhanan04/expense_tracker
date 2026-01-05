import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_tracker/models/expense.dart';

class ExpenseStorage {
  static const String _expensesKey = 'expenses';

  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final expensesJson = expenses.map((e) => _expenseToJson(e)).toList();
    await prefs.setString(_expensesKey, jsonEncode(expensesJson));
  }

  static Future<List<Expense>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final expensesString = prefs.getString(_expensesKey);
    if (expensesString == null) return [];
    final expensesJson = jsonDecode(expensesString) as List<dynamic>;
    return expensesJson.map((e) => _expenseFromJson(e)).toList();
  }

  static Map<String, dynamic> _expenseToJson(Expense expense) {
    return {
      'id': expense.id,
      'title': expense.title,
      'amount': expense.amount,
      'date': expense.date.toIso8601String(),
      'category': expense.category.name,
    };
  }

  static Expense _expenseFromJson(Map<String, dynamic> json) {
    return Expense.withId(
      id: json['id'],
      date: DateTime.parse(json['date']),
      title: json['title'],
      amount: json['amount'],
      category: Category.values.firstWhere((c) => c.name == json['category']),
    );
  }
}
