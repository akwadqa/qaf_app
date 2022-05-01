import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';

part 'expenses_state.dart';

class ExpensesCubit extends Cubit<ExpensesState> {
  ExpensesCubit(this._expensesRepository, this._appDataCubit) : super(ExpensesInitial()){
    getExpenses();
  }

    final ExpensesRepository _expensesRepository;
    final AppDataCubit _appDataCubit;

    late List<Expense> _expenses;

    Future<void> getExpenses([String? category]) async{
      emit(ExpensesLoadInProgress());
      try {
        final GeneralResponse<List<Expense>> response = await _expensesRepository.getExpenses(_appDataCubit.state.event!.subject);
        if(response.statusCode == 200){
          if(response.data.isEmpty){
            emit(ExpensesLoadEmpty());
          }
          else{
            _expenses = response.data;
            emit(ExpensesLoadSuccess(_expenses));
          }
        }
        else{
          emit(ExpensesLoadFailure(response.message));
        }
      } catch (error) {
        emit(ExpensesLoadFailure(error.toString()));
      }
    }

    //TODO Attach this filter with UI
    // void categoryFilter(Category? category){
    //   if(category != null){
    //     emit(ExpensesLoadSuccess(_expenses.where((element) => element.employeeExpenses.where((element) => element.employeeExpenseType == category.expenseClaimTypeId).isNotEmpty).toList()));
    //   }
    // }
}
