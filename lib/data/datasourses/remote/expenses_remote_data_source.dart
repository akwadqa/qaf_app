import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/data/models/expense_model.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/global/end_points.dart';

abstract class ExpensesRemoteDataSource {
  Future<Response> getExpenses(String event, [String? category]);
  Future<Response> getCategories();
  Future<Response> postExpense(ExpenseModel expense, String country);
  Future<Response> deleteExpense(String employeeExpenseId);
  Future<Response> updateExpense({
    required String employeeExpenseId,
    String? currency,
    String? currencyExchange,
    String? description,
    String? employeeExpenseType,
    String? amount,
  });
  Future<Response> getExpenseDetails(String id);
  Future<Response> uploadImage(
      String fileName, String fileData, String docName);
}

class ExpensesRemoteDataSourceImpl implements ExpensesRemoteDataSource {
  final DioHelper _dioHelper;

  ExpensesRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> getExpenses(String event, [String? category]) async =>
      await _dioHelper.dio.get(EndPoints.getExpenses, queryParameters: {
        'event': event,
        if (category != null) 'category': category
      });

  @override
  Future<Response> getCategories() async =>
      await _dioHelper.dio.get(EndPoints.getCategories);

  @override
  Future<Response> postExpense(ExpenseModel expense, String country) async =>
      await _dioHelper.dio.post(EndPoints.postExpense,
          data: {'expenses': jsonEncode(expense.toJson(country))});

  @override
  Future<Response> deleteExpense(String employeeExpenseId) async {
    final formData = FormData.fromMap({
      'employee_expense_id': employeeExpenseId,
    });

    Response response =
        await _dioHelper.dio.delete(EndPoints.deleteExpense, data: formData);

    return response;
  }

  @override
  Future<Response> updateExpense({
    required String employeeExpenseId,
    String? currency,
    String? currencyExchange,
    String? description,
    String? employeeExpenseType,
    String? amount,
  }) async {
    FormData formData = FormData.fromMap({
      'employee_expense_id': employeeExpenseId,
      'currency': currency,
      'currency_exchange': currencyExchange,
      'description': description,
      'employee_expense_type': employeeExpenseType,
      'amount': amount,
    });

    return await _dioHelper.dio.put(EndPoints.updateExpense, data: formData);
  }

  @override
  Future<Response> getExpenseDetails(String id) async =>
      await _dioHelper.dio.get(EndPoints.getExpenseDetails,
          queryParameters: {'employee_expense_id': id});

  @override
  Future<Response> uploadImage(
      String fileName, String fileData, String docName) async {
    Dio dio = _dioHelper.dio;
    dio.options =
        dio.options.copyWith(baseUrl: '${AppConstants.hostUrl}/api/resource');
    return await dio.post(EndPoints.uploadImage, data: {
      'cmd': 'uploadfile',
      'doctype': 'Employee Expense',
      'docname': docName,
      'filename': fileName,
      'filedata': fileData,
      'from_form': 1
    });
  }
}
