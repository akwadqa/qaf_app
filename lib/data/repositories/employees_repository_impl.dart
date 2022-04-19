import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/employees_remote_data_source.dart';
import 'package:qaf/data/models/employee_model.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/repositories/employees_repository.dart';

class EmployeesRepositoryImpl implements EmployeesRepository{

  final EmployeesRemoteDataSource _employeesRemoteDataSource;

  EmployeesRepositoryImpl(this._employeesRemoteDataSource);

  @override
  Future<Employee> login(String username, String password) async {
    Response response = await _employeesRemoteDataSource.login(username, password);
    Employee auth = EmployeeModel.fromJson(response.data);
    return auth;
  }

}