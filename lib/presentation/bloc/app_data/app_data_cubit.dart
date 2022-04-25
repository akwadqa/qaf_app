import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qaf/data/models/employee_model.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/global/app_constants.dart';

class AppDataCubit extends Cubit<AppData> {
  AppDataCubit(this._flutterSecureStorage) : super(const AppData());

  final FlutterSecureStorage _flutterSecureStorage;

  Future<void> initial() async {
    final String? stringEmployee = await _flutterSecureStorage.read(key: AppConstants.employeeKey);
    Employee? employee;
    if(stringEmployee != null){
      employee = EmployeeModel.fromJson(jsonDecode(stringEmployee));
    }
    final String? event = await _flutterSecureStorage.read(key: AppConstants.eventKey);
    final String? currency = await _flutterSecureStorage.read(key: AppConstants.currencyKey);

    AppData appData = AppData(employee: employee, event: event, currency: currency);
    emit(appData);
  }

  Future<void> setEmployee(Employee employee) async {
    await _flutterSecureStorage.write(key: AppConstants.employeeKey, value: jsonEncode((employee as EmployeeModel).toJson()));
    emit(state.copyWith(employee: employee));
  }

  Future<void> setEventAndCurrency(String event, String currency) async {
    await _flutterSecureStorage.write(key: AppConstants.eventKey, value: event);
    await _flutterSecureStorage.write(key: AppConstants.currencyKey, value: currency);
    emit(state.copyWith(event: event, currency: currency));
  }

  Future<void> editEvent(String event) async {
    await _flutterSecureStorage.write(key: AppConstants.eventKey, value: event);
    emit(state.copyWith(event: event));
  }

  Future<void> editCurrency(String currency) async {
    await _flutterSecureStorage.write(key: AppConstants.currencyKey, value: currency);
    emit(state.copyWith(currency: currency));
  }

  Future<void> logout() async {
    await _flutterSecureStorage.delete(key: AppConstants.employeeKey);
    await _flutterSecureStorage.delete(key: AppConstants.eventKey);
    await _flutterSecureStorage.delete(key: AppConstants.currencyKey);
    emit(const AppData());
  }
}
