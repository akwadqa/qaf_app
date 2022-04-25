import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/global/end_points.dart';

abstract class UtilitiesRemoteDataSource{
  Future<Response> getUtilities(String event);
}

class UtilitiesRemoteDataSourceImpl implements UtilitiesRemoteDataSource{

  final DioHelper _dioHelper;

  UtilitiesRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> getUtilities(String event) async =>
      await _dioHelper.dio.get(EndPoints.getUtilities, queryParameters: {'event' : event});
}