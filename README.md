# Expense Tracker — Flutter Project

A simple, clean expense tracker built to demonstrate junior-level Flutter
fundamentals: widgets, state management, data models, persistence, and
clean project structure.

## Features
- Add an expense (title, amount, category, date)
- View all expenses in a scrollable list
- Delete an expense
- See a bar chart of spending by category
- See total spent
- Data persists on the device (survives app restart)

## How to Run

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Create a fresh project shell (this generates the android/ios folders):
   ```
   flutter create expense_tracker
   ```
3. Replace the generated `lib/` folder and `pubspec.yaml` with the files
   from this project.
4. Install dependencies:
   ```
   flutter pub get
   ```
5. Run it:
   ```
   flutter run
   ```

## Project Structure (be ready to explain this)

```
lib/
├── main.dart                  # Entry point + app theme
├── models/
│   └── expense.dart           # Expense data model + Category enum
├── screens/
│   └── expenses_screen.dart   # Owns state, persistence, ties it together
└── widgets/
    ├── expense_item.dart      # One row in the list (StatelessWidget)
    ├── expense_chart.dart     # Bar chart by category (StatelessWidget)
    └── new_expense.dart       # Add-expense form (StatefulWidget)
```

This separation = "separation of concerns": models hold data, widgets
are reusable UI, screens are full pages.

---

## INTERVIEW CHEAT SHEET

Likely questions and short answers:

**Q: StatelessWidget vs StatefulWidget?**
Stateless only displays data passed in and never changes itself.
Stateful manages data that changes over time and rebuilds via setState.
Example: ExpenseItem is stateless; NewExpense (the form) is stateful.

**Q: What does setState do?**
It tells Flutter the state changed so it should rebuild the widget. If
you change a variable without setState, the UI won't update.

**Q: How does data flow in your app?**
State lives in the parent (ExpensesScreen). It flows DOWN to children
as parameters. Changes flow UP via callbacks (onAddExpense, onDelete).
This is called "lifting state up" / single source of truth.

**Q: How do you persist data?**
Objects can't be saved directly, so I serialize them: toJson() converts
an Expense to a Map, jsonEncode turns the list into a string, and
shared_preferences saves that string. On load I reverse the process.

**Q: What is initState / dispose for?**
initState runs once when a widget is created — good for loading data.
dispose runs when it's destroyed — I use it to dispose TextEditing
controllers and prevent memory leaks.

**Q: Why ListView.builder instead of ListView?**
builder only creates the rows currently visible, so it stays fast even
with thousands of items.

**Q: How do you handle async?**
async/await with Future. Loading saved data is async; I show a
CircularProgressIndicator while _isLoading is true.

**Q: What would you improve with more time?**
- Use a state management package (Provider/Riverpod) instead of setState
  as the app grows
- Add editing of expenses, filtering by date range
- Add unit/widget tests
- Use a proper database (sqflite/Hive) instead of shared_preferences
  for larger data

Knowing the LIMITATIONS and next steps impresses interviewers as much
as the code itself.
