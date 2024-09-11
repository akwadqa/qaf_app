import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/entities/event.dart';

class AppData extends Equatable{
  final Employee? employee;
  final Event? event;

  const AppData({this.employee, this.event});

  AppData copyWith({
    Employee? employee,
    Event? event,
  }) =>
      AppData(
        employee: employee ?? this.employee,
        event: event ?? this.event,
      );

  @override
  List<Object?> get props => [employee, event];
}