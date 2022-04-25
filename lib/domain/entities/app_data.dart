import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/employee.dart';

class AppData extends Equatable{
  final Employee? employee;
  final String? event;
  final String? currency;

  const AppData({this.employee, this.event, this.currency});

  AppData copyWith({
    Employee? employee,
    String? event,
    String? currency
  }) =>
      AppData(
        employee: employee ?? this.employee,
        event: event ?? this.event,
          currency: currency ?? this.currency
      );

  @override
  List<Object?> get props => [employee, event, currency];
}