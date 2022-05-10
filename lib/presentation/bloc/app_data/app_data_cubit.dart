import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qaf/data/models/employee_model.dart';
import 'package:qaf/data/models/event_model.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';

class AppDataCubit extends Cubit<AppData> {
  AppDataCubit(this._flutterSecureStorage) : super(const AppData());

  final FlutterSecureStorage _flutterSecureStorage;

  Future<void> initial() async {
    final String? stringEmployee = await _flutterSecureStorage.read(key: AppConstants.employeeKey);
    Employee? employee;
    if(stringEmployee != null){
      employee = EmployeeModel.fromJson(jsonDecode(stringEmployee));
    }
    final String? stringEvent = await _flutterSecureStorage.read(key: AppConstants.eventKey);
    Event? event;
    if(stringEvent != null){
      event = EventModel.fromJson(jsonDecode(stringEvent));
    }
    AppData appData = AppData(employee: employee, event: event);
    emit(appData);
  }

  Future<void> saveEmployee(Employee employee) async {
    await _flutterSecureStorage.write(key: AppConstants.employeeKey, value: jsonEncode((employee as EmployeeModel).toJson()));
    emit(state.copyWith(employee: employee));
  }

  Future<void> saveEvent(Event event) async {
    await _flutterSecureStorage.write(key: AppConstants.eventKey, value: jsonEncode((event as EventModel).toJson()));
    setEvent(event);
  }

  Future<void> updateEvent(Event event) async{
    await saveEvent(event);
    await getIt<UtilitiesCubit>().getUtilities();
    await getIt<ExpensesCubit>().getExpenses();
  }

  void setEvent(Event event) => emit(state.copyWith(event: event));

  Future<void> logout() async {
    await _flutterSecureStorage.delete(key: AppConstants.employeeKey);
    await _flutterSecureStorage.delete(key: AppConstants.eventKey);
    await getIt.resetLazySingleton<ExpensesCubit>();
    await getIt.resetLazySingleton<UtilitiesCubit>();
    emit(const AppData());
  }
}
