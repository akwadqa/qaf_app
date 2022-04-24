import 'package:flutter/material.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/global/app_constants.dart';

class ExpensesItem extends StatelessWidget {
  const ExpensesItem({Key? key, required this.expenseItem}) : super(key: key);
  final Expense expenseItem;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Expanded(child: Image.asset(AppConstants.receipt)),
          Expanded(flex: 3, child: DefaultTextStyle.merge(
            style: const TextStyle(color: Colors.black, fontSize: 15.0, fontWeight: FontWeight.w600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  ListView.separated(
                    itemBuilder: (BuildContext context, int index){
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(expenseItem.employeeExpenses[index].employeeExpenseType),
                          Text('${expenseItem.currency} ${expenseItem.employeeExpenses[index].amount}', style: const TextStyle(fontSize: 12.0))
                        ],
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) => const SizedBox(height: 10.0),
                    itemCount: expenseItem.employeeExpenses.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(expenseItem.expenseDate, style: const TextStyle(fontSize: 12.0)),
                      Text('${expenseItem.currency} ${expenseItem.total}', style: const TextStyle(fontSize: 14.0))
                    ],
                  )
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
