import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/expenses_remote_data_source.dart';
import 'package:qaf/data/models/category_model.dart';
import 'package:qaf/data/models/expense_model.dart';
import 'package:qaf/data/models/general_response_model.dart';
import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';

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
}