import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {

  final List<Expense> _registerExpenses = [
  // Food
  Expense(
    title: 'Lunch at Subway',
    amount: 12.50,
    date: DateTime.now(),
    category: Category.food,
  ),
  Expense(
    title: 'Dinner at KFC',
    amount: 15.99,
    date: DateTime.now(),
    category: Category.food,
  ),
  Expense(
    title: 'Fast Food Combo',
    amount: 20.75,
    date: DateTime.now(),
    category: Category.food,
  ),

  // Leisure
  Expense(
    title: 'Movie Night',
    amount: 18.00,
    date: DateTime.now(),
    category: Category.leisure,
  ),
  Expense(
    title: 'Netflix Subscription',
    amount: 20.99,
    date: DateTime.now(),
    category: Category.leisure,
  ),

  // Travel
  Expense(
    title: 'Bus Ticket',
    amount: 10.75,
    date: DateTime.now(),
    category: Category.travel,
  ),
  Expense(
    title: 'Uber Ride',
    amount: 11.40,
    date: DateTime.now(),
    category: Category.travel,
  ),
  Expense(
    title: 'Weekend Trip',
    amount: 100.00,
    date: DateTime.now(),
    category: Category.travel,
  ),

  // Work
  Expense(
    title: 'Coffee with Client',
    amount: 5.20,
    date: DateTime.now(),
    category: Category.work,
  ),
  Expense(
    title: 'Office Stationery',
    amount: 22.30,
    date: DateTime.now(),
    category: Category.work,
  ),
];
  void _openAddExpenseOverlay() {
  showModalBottomSheet(
    useSafeArea: true,
    isScrollControlled: true,
    context: context,
    builder: (ctx) => NewExpense(
      onAddExpense: _AddExpense,
      expenseToEdit: null,
      onEditExpense: null,
    ),
  );
}
  void _openEditExpenseOverlay(Expense expenseToEdit) {
  showModalBottomSheet(
    useSafeArea: true,
    isScrollControlled: true,
    context: context,
    builder: (ctx) => NewExpense(
      expenseToEdit: expenseToEdit,
      onAddExpense: _AddExpense, // still support new
      onEditExpense: (updatedExpense) {
        _editExpense(expenseToEdit, updatedExpense);
      },
    ),
  );
}


  void _AddExpense (Expense expense) {
    setState(() {
      _registerExpenses.add(expense);
    });
  }

  void _editExpense(Expense oldExpense, Expense updatedExpense) {
  final index = _registerExpenses.indexOf(oldExpense);
  setState(() {
    _registerExpenses[index] = updatedExpense;
  });
}


  void _removeExpense(Expense expense) {

    final expenseIndex = _registerExpenses.indexOf(expense);

    setState(() {
      _registerExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense Deleted!'),
        action: SnackBarAction(label: 'Undo', onPressed: () {
          setState(() {
            _registerExpenses.insert(expenseIndex, expense);
          });
        }),
        ),
        );
  }

  @override
  Widget build(context) {

    final width = MediaQuery.of(context).size.width;
    MediaQuery.of(context).size.height;

    Widget mainContent = const Center(child: Text('No Expenses Found! Start Adding Some'),);
    if(_registerExpenses.isNotEmpty) {
      mainContent = ExpensesList(
      expenses: _registerExpenses,
      onRemoveExpense: _removeExpense,
      onEditExpense: _openEditExpenseOverlay,
);

    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter ExpenseTracker'),
        actions: [
        IconButton(
         onPressed: _openAddExpenseOverlay,
         icon: Icon(Icons.add)),
      ],),
      body: width<600 ? Column(children: [
        Chart(expenses: _registerExpenses),
        Expanded(
          child: mainContent,
          ),
      ],
      )
      : Row(children: [
        Expanded(child: Chart(expenses: _registerExpenses)),
        Expanded(
          child: mainContent,
          ),
      ],),
    );
  }
}
