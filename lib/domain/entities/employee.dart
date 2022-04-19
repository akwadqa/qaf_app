import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/key_details.dart';

class Employee extends Equatable{
  final String message;
  final String homePage;
  final String fullName;
  final String userName;
  final String employeeId;
  final String employeeName;
  final KeyDetails keyDetails;

  const Employee
      ({
      required this.message,
      required this.homePage,
      required this.fullName,
      required this.userName,
      required this.employeeId,
      required this.employeeName,
      required this.keyDetails,
      });

  String get token => 'token ${keyDetails.apiKey}:${keyDetails.apiSecret}';

  Employee copyWith({
    String? message,
    String? homePage,
    String? fullName,
    String? userName,
    String? employeeId,
    String? employeeName,
    KeyDetails? keyDetails,
  }) =>
      Employee(
        message: message ?? this.message,
        homePage: homePage ?? this.homePage,
        fullName: fullName ?? this.fullName,
        userName: userName ?? this.userName,
        employeeId: employeeId ?? this.employeeId,
        employeeName: employeeName ?? this.employeeName,
        keyDetails: keyDetails ?? this.keyDetails
      );

  @override
  List<Object?> get props => [message, homePage, fullName, userName, employeeId, employeeName, keyDetails];
}