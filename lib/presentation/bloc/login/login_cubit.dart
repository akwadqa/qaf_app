import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:qaf/domain/entities/employee.dart';
import 'package:qaf/domain/repositories/employees_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:queen_validators/queen_validators.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._employeesRepository, this._appDataCubit) : super(LoginInitial()){
    _initial();
  }

  Future<void> _initial() async {
    await _appDataCubit.initial();
    FlutterNativeSplash.remove();
    if(_appDataCubit.state.employee != null && _appDataCubit.state.event != null){
      emit(LoginAndSelectEventLoadSuccess());
    }
    else if(_appDataCubit.state.employee != null){
      emit(LoginLoadSuccess());
    }
  }

  final EmployeesRepository _employeesRepository;

  final AppDataCubit _appDataCubit;

  final GlobalKey<FormState> _formKey = GlobalKey();

  String? _username;
  String? _password;

  GlobalKey get formKey => _formKey;

  String? Function(String?)? validator(BuildContext context) => qValidator([IsRequired(AppLocalizations.of(context)!.required)]);

  void onSavedEmail(value) => _username = value;

  void onSavedPassword(value) => _password = value;

  Future<void> login() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      emit(LoginLoadInProgress());
      try {
        final Employee employee = await _employeesRepository.login(_username!, _password!);
        await _appDataCubit.saveEmployee(employee);
        emit(LoginLoadSuccess());
      } catch (error) {
        emit(LoginLoadFailure(error.toString()));
      }
    }
  }
}
