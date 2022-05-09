import 'package:qaf/data/models/currency_model.dart';
import 'package:qaf/data/models/employee_expenses_model.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/global/app_constants.dart';

class ExpenseModel extends Expense {
  const ExpenseModel({
    final String? name,
    final String? employee,
    required final String eventId,
    required final String expenseDate,
    required final CurrencyModel currency,
    required final double currencyExchange,
    required final String description,
    final double? total,
    final double? baseTotal,
    final String? baseCurrency,
    required final String image,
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
    image: image,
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
        eventId: json['event_id'] ?? '400mH - SAMBA S AFRICA / GER attc-36',
        expenseDate: json['expense_date'],
        currency: CurrencyModel.fromJson(json['expense_currency']),
        currencyExchange: json['currency_exchange'],
        description: json['description'],
        total: json['total'],
        baseTotal: json['base_total'],
        baseCurrency: json['company_currency'],
        image: '${AppConstants.hostUrl}${(json['attachments'] as List).isNotEmpty ? json['attachments'][0]['file_url'] : '/files/my account.jpg'}',
        employeeExpenses: employeeExpensesList
    );
  }

  Map<String, dynamic> toJson(String country) {
    final map = <String, dynamic>{};
    map['event'] = eventId;
    map['expense_date'] = expenseDate;
    map['country'] = country;
    map['currency'] = currency.currencyId;
    map['currency_exchange'] = currencyExchange;
    map['description'] = description;
    map['employee_expenses'] = (employeeExpenses as List<EmployeeExpensesModel>).map((v) => v.toJson()).toList();
    return map;
  }
}