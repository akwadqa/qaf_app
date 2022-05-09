import 'package:flutter/material.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

class EmployeeExpensesTable extends StatelessWidget {
  const EmployeeExpensesTable({Key? key, required this.expense}) : super(key: key);
  final Expense expense;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 15.0),
      padding: const EdgeInsets.all(15.0),
      child: Table(
        border: const TableBorder(horizontalInside: BorderSide(color: AppColors.darkGray)),
        columnWidths: const {
          0 : FlexColumnWidth(2.0)
        },
        children: [
          TableRow(
            children: [
              _Text(AppLocalizations.of(context)!.category, color: Colors.grey, fontWeight: FontWeight.w600),
              _Text(AppLocalizations.of(context)!.amount, color: Colors.grey, fontWeight: FontWeight.w600),
              _Text(AppLocalizations.of(context)!.baseAmount, color: Colors.grey, fontWeight: FontWeight.w600)
            ]
          ),
          ...List<TableRow>.generate(expense.employeeExpenses.length, (index) => TableRow(
            children: [
              _Text(expense.employeeExpenses[index].employeeExpenseType!),
              _Text('${expense.currency.currencyId} ${expense.employeeExpenses[index].amount}'),
              _Text('${expense.baseCurrency} ${expense.employeeExpenses[index].baseAmount}'),
            ]
          )),
          TableRow(
              children: [
                const SizedBox(),
                _Text('${expense.currency.currencyId} ${expense.total}', fontSize: 13.0, fontWeight: FontWeight.w600),
                _Text('${expense.baseCurrency} ${expense.baseTotal}', fontSize: 13.0, fontWeight: FontWeight.w600)
              ]
          ),
        ],
      ),
    );
  }
}

class _Text extends StatelessWidget {
  const _Text(this.text, {Key? key, this.color = Colors.black, this.fontSize = 12.0, this.fontWeight = FontWeight.w400}) : super(key: key);
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(text, style: TextStyle(color: color, fontSize: fontSize, fontWeight: fontWeight)),
    );
  }
}

