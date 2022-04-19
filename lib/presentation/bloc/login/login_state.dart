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
  @override
  List<Object> get props => [];
}
class LoginAndSelectEventLoadSuccess extends LoginState {
  @override
  List<Object> get props => [];
}
class LoginLoadFailure extends LoginState {
  final String error;

  const LoginLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
