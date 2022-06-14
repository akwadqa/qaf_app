part of 'initial_app_cubit.dart';

abstract class InitialAppState extends Equatable {
  const InitialAppState();
}

class InitialAppInitial extends InitialAppState {
  @override
  List<Object> get props => [];
}
class InitialAppLoadInProgress extends InitialAppState {
  @override
  List<Object> get props => [];
}
class InitialAppLoadSuccess extends InitialAppState {
  final VersionData versionData;
  const InitialAppLoadSuccess(this.versionData);
  @override
  List<Object> get props => [];
}
class InitialAppLoadFailure extends InitialAppState {
  final String error;

  const InitialAppLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
class Authenticated extends InitialAppState {
  @override
  List<Object> get props => [];
}
class PartialAuthenticated extends InitialAppState {
  @override
  List<Object> get props => [];
}
class Unauthenticated extends InitialAppState {
  @override
  List<Object> get props => [];
}
