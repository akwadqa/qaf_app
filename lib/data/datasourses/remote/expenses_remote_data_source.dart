import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/global/end_points.dart';

abstract class ExpensesRemoteDataSource{
  Future<Response> getExpenses(String event, [String? category]);
  Future<Response> getCategories();
}

class ExpensesRemoteDataSourceImpl implements ExpensesRemoteDataSource{

  final DioHelper _dioHelper;

  ExpensesRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> getExpenses(String event, [String? category]) async =>
      await _dioHelper.dio.get(EndPoints.getExpenses, queryParameters: {
        'events' : event,
        if(category != null) 'category' : category
      });

  @override
  Future<Response> getCategories() async => await _dioHelper.dio.get(EndPoints.getCategories);
}