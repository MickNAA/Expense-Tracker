import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseChart extends StatelessWidget {
  final List<Expense> expenses;

  const ExpenseChart({super.key, required this.expenses});

  // For each category, sum up the amounts of all expenses in it.
  Map<Category, double> get _totalsByCategory {
    final Map<Category, double> totals = {};
    for (final category in Category.values) {
      totals[category] = 0;
    }
    for (final expense in expenses) {
      totals[expense.category] = totals[expense.category]! + expense.amount;
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final totals = _totalsByCategory;
    final maxAmount = totals.values.isEmpty
        ? 0.0
        : totals.values.reduce((a, b) => a > b ? a : b);

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Spending by Category',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: totals.entries.map((entry) {
                  final fraction =
                      maxAmount == 0 ? 0.0 : entry.value / maxAmount;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '\$${entry.value.toStringAsFixed(0)}',
                        style: const TextStyle(fontSize: 11),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 22,
                        height: 120 * fraction,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      // Expanded(
                      //   child: FractionallySizedBox(
                      //     alignment: Alignment.bottomCenter,
                      //     heightFactor: fraction == 0 ? 0.01 : fraction,
                      //     child: Container(
                      //       width: 22,
                      //       decoration: BoxDecoration(
                      //         color: Theme.of(context).colorScheme.primary,
                      //         borderRadius: BorderRadius.circular(4),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      const SizedBox(height: 4),
                      Icon(categoryIcons[entry.key], size: 18),
                      const SizedBox(height: 2),
                      Text(
                        entry.key.name,
                        style: const TextStyle(fontSize: 10),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
