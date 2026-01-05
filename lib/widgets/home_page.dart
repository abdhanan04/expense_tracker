import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_page.dart';
import 'package:expense_tracker/widgets/chart_page.dart';
import 'package:expense_tracker/widgets/monthly_summary.dart';
import 'package:expense_tracker/services/expense_storage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  final List<Expense> _registerExpenses = [];

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  Future<void> _loadExpenses() async {
    final expenses = await ExpenseStorage.loadExpenses();
    setState(() {
      _registerExpenses.clear();
      _registerExpenses.addAll(expenses);
    });
  }

  Future<void> _saveExpenses() async {
    await ExpenseStorage.saveExpenses(_registerExpenses);
  }

  void _addExpense(Expense expense) {
    setState(() {
      _registerExpenses.add(expense);
    });
    _saveExpenses();
  }

  void _editExpense(Expense oldExpense, Expense updatedExpense) {
    final index = _registerExpenses.indexOf(oldExpense);
    setState(() {
      _registerExpenses[index] = updatedExpense;
    });
    _saveExpenses();
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = _registerExpenses.indexOf(expense);

    setState(() {
      _registerExpenses.remove(expense);
    });
    _saveExpenses();
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense Deleted!'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _registerExpenses.insert(expenseIndex, expense);
            });
            _saveExpenses();
          },
        ),
      ),
    );
  }

  void _navigateToExpenses() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => ExpensesPage(
          expenses: _registerExpenses,
          onAddExpense: _addExpense,
          onEditExpense: _editExpense,
          onRemoveExpense: _removeExpense,
        ),
      ),
    );
  }

  void _navigateToChart() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => ChartPage(expenses: _registerExpenses),
      ),
    );
  }

  void _navigateToMonthlySummary() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MonthlySummary(expenses: _registerExpenses),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        backgroundColor: Colors.white.withOpacity(0.8),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.light
                ? [
                    const Color(0xFFFEAC5E).withOpacity(0.15),
                    const Color(0xFFC779D0).withOpacity(0.1),
                    const Color(0xFF4BC0C8).withOpacity(0.05),
                  ]
                : [
                    const Color(0xFF1E40AF).withOpacity(0.15),
                    const Color(0xFF3B82F6).withOpacity(0.1),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: Theme.of(context).brightness == Brightness.light
                ? const [0.0, 0.5, 1.0]
                : const [0.0, 1.0],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 24),
                Text(
                  'Welcome to Expense Tracker!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Manage your expenses efficiently and stay on top of your finances',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onBackground.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _navigateToExpenses,
                        child: Card(
                          elevation: 8,
                          shadowColor: Theme.of(
                            context,
                          ).colorScheme.shadow.withOpacity(0.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 170,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.1),
                                  Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(0.05),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                                Icon(
                                  Icons.receipt_long,
                                  size: 48,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'View Expenses',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: GestureDetector(
                        onTap: _navigateToChart,
                        child: Card(
                          elevation: 8,
                          shadowColor: Theme.of(
                            context,
                          ).colorScheme.shadow.withOpacity(0.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 170,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(0.1),
                                  Theme.of(
                                    context,
                                  ).colorScheme.tertiary.withOpacity(0.05),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.bar_chart,
                                  size: 48,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'View Chart',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: _navigateToMonthlySummary,
                  child: Card(
                    elevation: 8,
                    shadowColor: Theme.of(
                      context,
                    ).colorScheme.shadow.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 120,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(
                              context,
                            ).colorScheme.tertiary.withOpacity(0.1),
                            Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_view_month,
                            size: 48,
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            'Monthly Summary',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
