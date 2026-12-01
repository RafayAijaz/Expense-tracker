import 'package:expense_tracker/model/expense.dart';
final List<Expense> registeredExpenses = [
    Expense(
      title: "Flutter Course",
      amount: 19.19,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: "Movie",
      amount: 20,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];