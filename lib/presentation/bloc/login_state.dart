part of 'login_cubit.dart';

abstract class LoginState extends Equatable {
  const LoginState();
}

class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}
class LoginLoadInProgress extends LoginState {
  @override
  List<Object> get props => [];
}
class LoginLoadSuccess extends LoginState {
  final Auth auth;
  const LoginLoadSuccess(this.auth);
  @override
  List<Object> get props => [auth];
}
class LoginLoadFailure extends LoginState {
  final String error;

  const LoginLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
