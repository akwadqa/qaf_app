import 'package:qaf/domain/entities/employee.dart';

abstract class EmployeesRepository{
  Future<Employee> login(String username, String password);
}