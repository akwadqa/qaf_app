import 'package:qaf/data/models/key_details_model.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/entities/key_details.dart';

class EmployeeModel extends Employee{
  const EmployeeModel({
    required final String message,
    required final String homePage,
    required final String fullName,
    required final String userName,
    required final String employeeId,
    required final String employeeName,
    required final KeyDetails keyDetails
  }) : super(
      message: message,
      homePage: homePage,
      fullName: fullName,
      userName: userName,
      employeeId: employeeId,
    employeeName: employeeName,
    keyDetails: keyDetails
  );

  factory EmployeeModel.fromJson(dynamic json) {
    return EmployeeModel(
        message: json['message'],
        homePage: json['home_page'],
        fullName: json['full_name'],
        userName: json['user_name'],
        employeeId: json['employee_id'],
        employeeName: json['employee_name'],
      keyDetails: KeyDetailsModel.fromJson(json['key_details'])
    );
  }
}