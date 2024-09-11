import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/global/end_points.dart';

abstract class EmployeesRemoteDataSource{
  Future<Response> login(String username, String password);
}

class EmployeesRemoteDataSourceImpl implements EmployeesRemoteDataSource{

  final DioHelper _dioHelper;

  EmployeesRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> login(String username, String password) async =>
      await _dioHelper.dio.post(EndPoints.login,
      data: {
        'usr' : username,
        'pwd' : password
      });
}