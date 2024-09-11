import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/global/end_points.dart';

abstract class CurrenciesRemoteDataSource{
  Future<Response> getCurrencies(String event);
}

class CurrenciesRemoteDataSourceImpl implements CurrenciesRemoteDataSource{

  final DioHelper _dioHelper;

  CurrenciesRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> getCurrencies(String event) async =>
      await _dioHelper.dio.get(EndPoints.getCurrencies, queryParameters: {'event' : event});
}