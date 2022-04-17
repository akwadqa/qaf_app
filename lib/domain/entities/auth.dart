import 'package:equatable/equatable.dart';

class Auth extends Equatable{
  final String message;
  final String homePage;
  final String fullName;
  final String userName;
  final String employeeId;
  final String employeeName;

  const Auth
      ({
      required this.message,
      required this.homePage,
      required this.fullName,
      required this.userName,
      required this.employeeId,
      required this.employeeName
      });

  @override
  List<Object?> get props => [message, homePage, fullName, userName, employeeId, employeeName];
}