import 'package:uuid/uuid.dart';

// for custom unique string for each expense
const uuid = Uuid();

//for predefined values of expenses
enum Category { food, leisure, travel, work }

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
}
