import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/employee_expenses.dart';

class Expense extends Equatable{
  final String name;
  final String employee;
  final String eventId;
  final String expenseDate;
  final Currency currency;
  final double currencyExchange;
  final String description;
  final double total;
  final double baseTotal;
  final String baseCurrency;
  final String imageUrl;
  final List<EmployeeExpenses> employeeExpenses;

  const Expense
      ({
      required this.name,
      required this.employee,
      required this.eventId,
      required this.expenseDate,
      required this.currency,
      required this.currencyExchange,
      required this.description,
      required this.total,
      required this.baseTotal,
      required this.baseCurrency,
      required this.imageUrl,
      required this.employeeExpenses
      });

  Expense copyWith({String? name,
    String? employee,
    String? eventId,
    String? expenseDate,
    Currency? currency,
    double? currencyExchange,
    String? description,
    double? total,
    double? baseTotal,
    String? baseCurrency,
    String? imageUrl,
    List<EmployeeExpenses>? employeeExpenses,
  }) => Expense(
    name: name ?? this.name,
    employee: employee ?? this.employee,
    eventId: eventId ?? this.eventId,
    expenseDate: expenseDate ?? this.expenseDate,
    currency: currency ?? this.currency,
    currencyExchange: currencyExchange ?? this.currencyExchange,
    description: description ?? this.description,
    total: total ?? this.total,
    baseTotal: baseTotal ?? this.baseTotal,
    baseCurrency: baseCurrency ?? this.baseCurrency,
    imageUrl: imageUrl ?? this.imageUrl,
    employeeExpenses: employeeExpenses ?? this.employeeExpenses,
  );

  @override
  List<Object?> get props => [
    name,
    employee,
    eventId,
    expenseDate,
    currency,
    currencyExchange,
    description,
    total,
    baseTotal,
    baseCurrency,
    imageUrl,
    employeeExpenses
  ];
}