import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';
import '../widgets/expense_item.dart';
import '../widgets/expense_chart.dart';
import '../widgets/new_expense.dart';

// This screen is the "brain" of the app. It owns the list of expenses
// (the single source of truth), loads/saves them, and passes data down
// to the chart, the list, and the form.
class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  List<Expense> _expenses = [];
  bool _isLoading = true;

  // initState runs once when the screen is first created. It is the
  // right place to kick off loading saved data.
  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  // Loads the saved expenses from device storage. shared_preferences
  // stores small key-value data. We save the list as a JSON string.
  Future<void> _loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString('expenses');
    if (stored != null) {
      final List decoded = jsonDecode(stored);
      _expenses = decoded.map((e) => Expense.fromJson(e)).toList();
    }
    setState(() {
      _isLoading = false;
    });
  }

  // Saves the current list back to device storage as JSON.
  Future<void> _saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_expenses.map((e) => e.toJson()).toList());
    await prefs.setString('expenses', encoded);
  }

  void _addExpense(Expense expense) {
    setState(() {
      _expenses.add(expense);
    });
    _saveExpenses();
  }

  void _deleteExpense(Expense expense) {
    setState(() {
      _expenses.removeWhere((e) => e.id == expense.id);
    });
    _saveExpenses();
  }

  // Opens the add-expense form in a bottom sheet.
  void _openAddExpenseForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  double get _totalSpent {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  @override
  Widget build(BuildContext context) {
    // We decide what to show based on state: a spinner while loading,
    // an empty message if there is no data, or the full content.
    Widget mainContent;

    if (_isLoading) {
      mainContent = const Center(child: CircularProgressIndicator());
    } else if (_expenses.isEmpty) {
      mainContent = const Center(
        child: Text(
          'No expenses yet.\nTap + to add one!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 30),
        ),
      );
    } else {
      mainContent = Column(
        children: [
          ExpenseChart(expenses: _expenses),
          Expanded(
            // ListView.builder is efficient: it only builds the rows
            // currently visible, not all of them at once.
            child: ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (ctx, index) => ExpenseItem(
                expense: _expenses[index],
                onDelete: () => _deleteExpense(_expenses[index]),
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Expense Tracker',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Total: \$${_totalSpent.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: mainContent,
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExpenseForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
