import 'package:qaf/domain/entities/auth.dart';

class AuthModel extends Auth{
  const AuthModel({
    required String message,
    required String homePage,
    required String fullName,
    required String userName,
    required String employeeId,
    required String employeeName,
  }) : super(
      message: message,
      homePage: homePage,
      fullName: fullName,
      userName: userName,
      employeeId: employeeId,
    employeeName: employeeName
  );

  factory AuthModel.fromJson(dynamic json) {
    return AuthModel(
        message: json['message'],
        homePage: json['home_page'],
        fullName: json['full_name'],
        userName: json['user_name'],
        employeeId: json['employee_id'],
        employeeName: json['employee_name']
    );
  }
}