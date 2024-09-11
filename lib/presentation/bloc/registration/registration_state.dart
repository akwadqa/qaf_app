part of 'registration_cubit.dart';

abstract class RegistrationState extends Equatable {
  const RegistrationState();
}

class RegistrationInitial extends RegistrationState {
  @override
  List<Object> get props => [];
}

class RegisterLoadInProgress extends RegistrationState {
  @override
  List<Object> get props => [];
}

class RegisterLoadSuccess extends RegistrationState {
  final String message;

  const RegisterLoadSuccess(this.message);
  @override
  List<Object> get props => [];
}
