import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/expenses_remote_data_source.dart';
import 'package:qaf/data/models/category_model.dart';
import 'package:qaf/data/models/currency_model.dart';
import 'package:qaf/data/models/employee_expenses_model.dart';
import 'package:qaf/data/models/expense_model.dart';
import 'package:qaf/data/models/general_response_model.dart';
import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
import 'package:qaf/global/app_constants.dart';

class ExpensesRepositoryImpl implements ExpensesRepository{

  final ExpensesRemoteDataSource _expenseRemoteDataSource;

  ExpensesRepositoryImpl(this._expenseRemoteDataSource);

  @override
  Future<GeneralResponse<List<Expense>>> getExpenses(String event, [String? category]) async {
    Response response = category != null ? await _expenseRemoteDataSource.getExpenses(event, category) : await _expenseRemoteDataSource.getExpenses(event);
    GeneralResponse<List<Expense>> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => (data as List).map((e) => ExpenseModel.fromJson(e)).toList());
    return generalResponse;
  }

  @override
  Future<GeneralResponse<List<Category>>> getCategories() async {
    Response response = await _expenseRemoteDataSource.getCategories();
    GeneralResponse<List<Category>> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => (data as List).map((e) => CategoryModel.fromJson(e)).toList());
    return generalResponse;
  }

  @override
  Future<GeneralResponse<Expense>> postExpense(Expense expense, String country) async{
    Response response = await _expenseRemoteDataSource.postExpense(ExpenseModel(eventId: expense.eventId, expenseDate: expense.expenseDate, currency: CurrencyModel(currencyId: expense.currency.currencyId), currencyExchange: expense.currencyExchange, description: expense.description, image: expense.image, employeeExpenses: List<EmployeeExpensesModel>.generate(expense.employeeExpenses.length, (index) => EmployeeExpensesModel(amount: expense.employeeExpenses[index].amount!, employeeExpenseType: expense.employeeExpenses[index].employeeExpenseType!))), country);
    GeneralResponse<Expense> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => ExpenseModel.fromJson(data));
    return generalResponse;
  }

  @override
  Future<GeneralResponse<Expense>> getExpenseDetails(String id) async {
    Response response = await _expenseRemoteDataSource.getExpenseDetails(id);
    GeneralResponse<Expense> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => ExpenseModel.fromJson(data[0]));
    return generalResponse;
  }

  @override
  Future<GeneralResponse<String>> uploadImage(String fileName, String fileData, String docName) async {
    Response response = await _expenseRemoteDataSource.uploadImage(fileName, fileData, docName);
    GeneralResponse<String> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => '${AppConstants.hostUrl}${data['file_url']}');
    return generalResponse;
  }
}