import 'package:flutter/material.dart';

// An enum is a fixed set of named values. Using an enum for categories
// (instead of plain strings) prevents typos and makes the code safer.
enum Category { food, travel, shopping, bills, entertainment, other }

// A helper map that pairs each category with an icon for the UI.
const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.travel: Icons.flight_takeoff,
  Category.shopping: Icons.shopping_bag,
  Category.bills: Icons.receipt_long,
  Category.entertainment: Icons.movie,
  Category.other: Icons.category,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  // Converts an Expense object into a Map so it can be saved as JSON.
  // We store the date as an ISO string and the category as its name.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category.name,
    };
  }

  // A factory constructor that rebuilds an Expense from saved JSON.
  // This is the reverse of toJson() and is used when loading data.
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      category: Category.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => Category.other,
      ),
    );
  }
}
