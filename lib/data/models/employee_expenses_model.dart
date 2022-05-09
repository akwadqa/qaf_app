import 'package:qaf/domain/entities/employee_expenses.dart';

class EmployeeExpensesModel extends EmployeeExpenses {
  const EmployeeExpensesModel({
    final String? expenseDate,
    required final String employeeExpenseType,
    required final double amount,
    final double? baseAmount,
  }) : super(
    expenseDate: expenseDate,
    employeeExpenseType: employeeExpenseType,
    amount: amount,
    baseAmount: baseAmount,
  );

  factory EmployeeExpensesModel.fromJson(dynamic json) {
    return EmployeeExpensesModel(
        expenseDate: json['expense_date'],
        employeeExpenseType: json['employee_expense_type'],
        amount: json['amount'],
    baseAmount: json['base_amount'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['employee_expense_type'] = employeeExpenseType;
    map['amount'] = amount;
    return map;
  }

}