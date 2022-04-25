import 'package:qaf/data/models/employee_expenses_model.dart';
import 'package:qaf/domain/entities/expense.dart';

class ExpenseModel extends Expense {
  const ExpenseModel({
    required final String name,
    required final String employee,
    required final String event,
    required final String expenseDate,
    required final String currency,
    required final double currencyExchange,
    required final String description,
    required final double total,
    required final double baseTotal,
    required final List<EmployeeExpensesModel> employeeExpenses,
  }) : super(
    name: name,
    employee: employee,
    event: event,
    expenseDate: expenseDate,
    currency: currency,
    currencyExchange: currencyExchange,
    description: description,
    total: total,
    baseTotal: baseTotal,
    employeeExpenses: employeeExpenses,
  );

  factory ExpenseModel.fromJson(dynamic json) {
    List<EmployeeExpensesModel> employeeExpensesList = [];
    employeeExpensesList = [];
    json['employee_expenses'].forEach((v) {
      employeeExpensesList.add(EmployeeExpensesModel.fromJson(v));
    });
    return ExpenseModel(
        name:  json['name'],
        employee:  json['employee'],
        event:  json['event'],
        expenseDate:  json['expense_date'],
        currency:  json['currency'],
        currencyExchange:  json['currency_exchange'],
        description:  json['description'],
        total:  json['total'],
        baseTotal:  json['base_total'],
        employeeExpenses: employeeExpensesList
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['employee'] = employee;
    map['events'] = event;
    map['expense_date'] = expenseDate;
    map['currency'] = currency;
    map['currency_exchange'] = currencyExchange;
    map['description'] = description;
    map['total'] = total;
    map['base_total'] = baseTotal;
    map['employee_expenses'] = (employeeExpenses as List<EmployeeExpensesModel>).map((v) => v.toJson()).toList();
    return map;
  }
}