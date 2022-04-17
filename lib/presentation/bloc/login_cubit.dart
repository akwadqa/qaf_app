import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:qaf/domain/entities/auth.dart';
import 'package:qaf/domain/repositories/auth_repository.dart';
import 'package:queen_validators/queen_validators.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authRepository) : super(LoginInitial());

  final AuthRepository _authRepository;

  final GlobalKey<FormState> _formKey = GlobalKey();

  String? _username;
  String? _password;

  GlobalKey get formKey => _formKey;

  String? Function(String?)? validator = qValidator([IsRequired()]);

  void onSavedEmail(value) => _username = value;

  void onSavedPassword(value) => _password = value;

  Future<void> login() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      emit(LoginLoadInProgress());
      try {
        final Auth auth =
            await _authRepository.login(_username!, _password!);
        emit(LoginLoadSuccess(auth));
      } catch (error) {
        emit(LoginLoadFailure(error.toString()));
      }
    }
  }
}
