import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:queen_validators/queen_validators.dart';

part 'registration_state.dart';

class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit() : super(RegistrationInitial());

  final GlobalKey<FormState> _formKey = GlobalKey();

  GlobalKey get formKey => _formKey;

  String? Function(String?)? fullNameValidator(BuildContext context) => qValidator([IsRequired()]);
  String? Function(String?)? emailValidator(BuildContext context) => qValidator([IsRequired(), const IsEmail()]);
  String? Function(String?)? passwordValidator(BuildContext context) => qValidator([IsRequired(), MinLength(8)]);


  Future<void> register() async {
    if (_formKey.currentState!.validate()) {
      emit(RegisterLoadInProgress());
      Timer.periodic(const Duration(milliseconds: 300), (timer) => emit(const RegisterLoadSuccess(AppConstants.successRegistrationMessage)));
    }
  }
}
