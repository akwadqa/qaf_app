part of 'utilities_cubit.dart';

abstract class UtilitiesState extends Equatable {
  const UtilitiesState();
}

class UtilitiesInitial extends UtilitiesState {
  @override
  List<Object> get props => [];
}
class UtilitiesLoadInProgress extends UtilitiesState {
  @override
  List<Object> get props => [];
}
class UtilitiesLoadSuccess extends UtilitiesState {
  final Utilities utilities;
  const UtilitiesLoadSuccess(this.utilities);
  @override
  List<Object> get props => [];
}
class UtilitiesLoadFailure extends UtilitiesState {
  final String error;

  const UtilitiesLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
