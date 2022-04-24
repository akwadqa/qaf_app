import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/employee_expenses.dart';

class Expense extends Equatable{
  final String name;
  final String employee;
  final String event;
  final String expenseDate;
  final String currency;
  final double currencyExchange;
  final String description;
  final double total;
  final double baseTotal;
  final List<EmployeeExpenses> employeeExpenses;

  const Expense
      ({
      required this.name,
      required this.employee,
      required this.event,
      required this.expenseDate,
      required this.currency,
      required this.currencyExchange,
      required this.description,
      required this.total,
      required this.baseTotal,
      required this.employeeExpenses
      });

  Expense copyWith({String? name,
    String? employee,
    String? event,
    String? expenseDate,
    String? currency,
    double? currencyExchange,
    String? description,
    double? total,
    double? baseTotal,
    List<EmployeeExpenses>? employeeExpenses,
  }) => Expense(
    name: name ?? this.name,
    employee: employee ?? this.employee,
    event: event ?? this.event,
    expenseDate: expenseDate ?? this.expenseDate,
    currency: currency ?? this.currency,
    currencyExchange: currencyExchange ?? this.currencyExchange,
    description: description ?? this.description,
    total: total ?? this.total,
    baseTotal: baseTotal ?? this.baseTotal,
    employeeExpenses: employeeExpenses ?? this.employeeExpenses,
  );

  @override
  List<Object?> get props => [
    name,
    employee,
    event,
    expenseDate,
    currency,
    currencyExchange,
    description,
    total,
    baseTotal,
    employeeExpenses
  ];
}