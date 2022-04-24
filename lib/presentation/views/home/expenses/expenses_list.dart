import 'package:flutter/material.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/presentation/views/home/expenses/expenses_item.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({Key? key, required this.expenses}) : super(key: key);
  final List<Expense> expenses;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (BuildContext context, int index){
          return ExpensesItem(expenseItem: expenses[index]);
        },
        separatorBuilder: (BuildContext context, int index) => const SizedBox(height: 10.0),
        itemCount: expenses.length
    );
  }
}
