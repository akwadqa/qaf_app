import 'package:flutter/material.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import '../../../../global/util.dart';

class EmployeeExpensesTable extends StatelessWidget {
  const EmployeeExpensesTable({super.key, required this.expense});
  final Expense expense;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 15.0),
      padding: const EdgeInsets.all(15.0),
      child: Table(
        border: const TableBorder(
            horizontalInside: BorderSide(color: AppColors.darkGray)),
        columnWidths: const {0: FlexColumnWidth(2.0)},
        children: [
          const TableRow(children: [
            _Text('Category', color: Colors.grey, fontWeight: FontWeight.w600),
            _Text('Amount', color: Colors.grey, fontWeight: FontWeight.w600),
            _Text('Base Amount',
                color: Colors.grey, fontWeight: FontWeight.w600)
          ]),
          ...List<TableRow>.generate(
              expense.employeeExpenses.length,
              (index) => TableRow(children: [
                    _Text(expense.employeeExpenses[index].employeeExpenseType!),
                    _Text(
                        '${expense.currency.symbol} ${Util().addCommonToNumber(expense.employeeExpenses[index].amount)}'),
                    _Text(
                        '${AppConstants.baseCurrencySymbol} ${Util().addCommonToNumber(expense.employeeExpenses[index].baseAmount)}'),
                  ])),
          TableRow(children: [
            const SizedBox(),
            _Text(
                '${expense.currency.symbol} ${Util().addCommonToNumber(expense.total)}',
                fontSize: 13.0,
                fontWeight: FontWeight.w600),
            _Text(
                '${AppConstants.baseCurrencySymbol} ${Util().addCommonToNumber(expense.baseTotal)}',
                fontSize: 13.0,
                fontWeight: FontWeight.w600)
          ]),
        ],
      ),
    );
  }
}

class _Text extends StatelessWidget {
  const _Text(this.text,
      {super.key,
      this.color = Colors.black,
      this.fontSize = 12.0,
      this.fontWeight = FontWeight.w400});
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(text,
          style: TextStyle(
              color: color, fontSize: fontSize, fontWeight: fontWeight)),
    );
  }
}
