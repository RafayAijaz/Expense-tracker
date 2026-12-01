import 'package:expense_tracker/data.dart';
import 'package:expense_tracker/widgets/expense_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'model/expense.dart';

class Expenses extends StatefulWidget {
  const Expenses( {super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  final data = registeredExpenses;

  void _openAddExpenseOverlay(){
    showModalBottomSheet(context: context, builder: (context){
      return NewExpense();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("Expense Tracker App", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),),
        actions: [
          IconButton(onPressed: _openAddExpenseOverlay, icon: Icon(Icons.add, color: Colors.white,))
        ],
      ),
      body: Column(
        children: [
          Expanded(child: ExpenseList(expenses: registeredExpenses,))
        ],
      ),
    );
  }
}
