part of 'currencies_cubit.dart';

abstract class CurrenciesState extends Equatable {
  const CurrenciesState();
}

class CurrenciesInitial extends CurrenciesState {
  @override
  List<Object> get props => [];
}
class CurrenciesLoadInProgress extends CurrenciesState {
  @override
  List<Object> get props => [];
}
class CurrenciesLoadSuccess extends CurrenciesState {
  final List<Currency> currencies;
  const CurrenciesLoadSuccess(this.currencies);
  @override
  List<Object> get props => [currencies];
}
class CurrenciesLoadEmpty extends CurrenciesState {
  @override
  List<Object> get props => [];
}
class CurrenciesLoadFailure extends CurrenciesState {
  final String error;
  const CurrenciesLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
