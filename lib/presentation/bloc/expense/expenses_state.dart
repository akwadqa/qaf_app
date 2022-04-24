part of 'expenses_cubit.dart';

abstract class ExpensesState extends Equatable {
  const ExpensesState();
}

class ExpensesInitial extends ExpensesState {
  @override
  List<Object> get props => [];
}
class ExpensesLoadInProgress extends ExpensesState {
  @override
  List<Object> get props => [];
}
class ExpensesLoadSuccess extends ExpensesState {
  final List<Expense> expenses;
  const ExpensesLoadSuccess(this.expenses);
  @override
  List<Object> get props => [expenses];
}
class ExpensesLoadEmpty extends ExpensesState {
  @override
  List<Object> get props => [];
}
class ExpensesLoadFailure extends ExpensesState {
  final String error;
  const ExpensesLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
