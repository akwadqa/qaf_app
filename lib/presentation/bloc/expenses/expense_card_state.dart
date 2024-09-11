part of 'expense_card_cubit.dart';

abstract class ExpenseCardState extends Equatable {
  const ExpenseCardState();
}

class ExpenseCardInitial extends ExpenseCardState {
  @override
  List<Object> get props => [];
}
class ExpenseCardLoadInProgress extends ExpenseCardState {
  @override
  List<Object> get props => [];
}
class ExpenseCardLoadSuccess extends ExpenseCardState {
  final Expense expense;
  const ExpenseCardLoadSuccess(this.expense);
  @override
  List<Object> get props => [expense];
}
class ExpenseCardLoadFailure extends ExpenseCardState {
  final String error;

  const ExpenseCardLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
class ExpenseCardUploadImageFailure extends ExpenseCardState {
  final String error;
  final Expense expense;
  const ExpenseCardUploadImageFailure(this.error, this.expense);
  @override
  List<Object> get props => [error, expense];
}
