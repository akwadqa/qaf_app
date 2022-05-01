import 'package:equatable/equatable.dart';

class EmployeeExpenses extends Equatable{
  final String? expenseDate;
  final String? employeeExpenseType;
  final double? amount;
  final double? baseAmount;

  const EmployeeExpenses
      ({
      this.expenseDate,
      this.employeeExpenseType,
      this.amount,
      this.baseAmount
      });

  EmployeeExpenses copyWith({
    String? expenseDate,
    String? employeeExpenseType,
    double? amount,
    double? baseAmount,
  }) => EmployeeExpenses(
    expenseDate: expenseDate ?? this.expenseDate,
    employeeExpenseType: employeeExpenseType ?? this.employeeExpenseType,
    amount: amount ?? this.amount,
    baseAmount: baseAmount ?? this.baseAmount,
  );

  @override
  List<Object?> get props => [
    expenseDate,
    employeeExpenseType,
    amount,
    baseAmount
  ];
}