import 'package:qaf/data/models/currency_model.dart';
import 'package:qaf/data/models/employee_expenses_model.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/global/app_constants.dart';

class ExpenseModel extends Expense {
  const ExpenseModel({
    required final String name,
    required final String employee,
    required final String eventId,
    required final String expenseDate,
    required final CurrencyModel currency,
    required final double currencyExchange,
    required final String description,
    required final double total,
    required final double baseTotal,
    required final String baseCurrency,
    required final String imageUrl,
    required final List<EmployeeExpensesModel> employeeExpenses,
  }) : super(
    name: name,
    employee: employee,
    eventId: eventId,
    expenseDate: expenseDate,
    currency: currency,
    currencyExchange: currencyExchange,
    description: description,
    total: total,
    baseTotal: baseTotal,
    baseCurrency: baseCurrency,
    imageUrl: imageUrl,
    employeeExpenses: employeeExpenses,
  );

  factory ExpenseModel.fromJson(dynamic json) {
    List<EmployeeExpensesModel> employeeExpensesList = [];
    employeeExpensesList = [];
    json['employee_expenses'].forEach((v) {
      employeeExpensesList.add(EmployeeExpensesModel.fromJson(v));
    });
    return ExpenseModel(
        name: json['name'],
        employee: json['employee'],
        eventId: json['event_id'],
        expenseDate: json['expense_date'],
        currency: CurrencyModel.fromJson(json['expense_currency']),
        currencyExchange: json['currency_exchange'],
        description: json['description'],
        total: json['total'],
        baseTotal: json['base_total'],
        baseCurrency: json['company_currency'],
        imageUrl: '${AppConstants.hostUrl}${json['attachments'][0]['file_url']}',
        employeeExpenses: employeeExpensesList
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['employee'] = employee;
    map['event_id'] = eventId;
    map['expense_date'] = expenseDate;
    map['expense_currency'] = (currency as CurrencyModel).toJson();
    map['currency_exchange'] = currencyExchange;
    map['description'] = description;
    map['total'] = total;
    map['base_total'] = baseTotal;
    map['company_currency'] = baseCurrency;
    map['employee_expenses'] = (employeeExpenses as List<EmployeeExpensesModel>).map((v) => v.toJson()).toList();
    return map;
  }
}