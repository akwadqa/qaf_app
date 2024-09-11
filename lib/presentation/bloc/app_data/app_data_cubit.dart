import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:qaf/data/models/employee_model.dart';
import 'package:qaf/data/models/event_model.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppDataCubit extends Cubit<AppData> {
  AppDataCubit(this._sharedPreferences) : super(const AppData());

  final SharedPreferences _sharedPreferences;

  Future<void> initial() async {
    final String? stringEmployee = _sharedPreferences.getString(AppConstants.employeeKey);
    Employee? employee;
    if(stringEmployee != null){
      employee = EmployeeModel.fromJson(jsonDecode(stringEmployee));
    }
    final String? stringEvent = _sharedPreferences.getString(AppConstants.eventKey);
    Event? event;
    if(stringEvent != null){
      event = EventModel.fromJson(jsonDecode(stringEvent));
    }
    AppData appData = AppData(employee: employee, event: event);
    emit(appData);
  }

  Future<void> saveEmployee(Employee employee) async {
    await _sharedPreferences.setString(AppConstants.employeeKey, jsonEncode((employee as EmployeeModel).toJson()));
    emit(state.copyWith(employee: employee));
  }

  Future<void> saveEvent(Event event) async {
    await _sharedPreferences.setString(AppConstants.eventKey, jsonEncode((event as EventModel).toJson()));
    setEvent(event);
  }

  Future<void> updateEvent(Event event) async{
    await saveEvent(event);
    await getIt<UtilitiesCubit>().getUtilities();
    await getIt<ExpensesCubit>().getExpenses();
  }

  void setEvent(Event event) => emit(state.copyWith(event: event));

  Future<void> logout() async {
    await _sharedPreferences.remove(AppConstants.employeeKey);
    await _sharedPreferences.remove(AppConstants.eventKey);
    await getIt.resetLazySingleton<ExpensesCubit>();
    await getIt.resetLazySingleton<UtilitiesCubit>();
    emit(const AppData());
  }
}
