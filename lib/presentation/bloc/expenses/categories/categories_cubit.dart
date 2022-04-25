import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._expensesRepository) : super(CategoriesInitial()){
    getCategories();
  }

  final ExpensesRepository _expensesRepository;

  Future<void> getCategories() async{
    emit(CategoriesLoadInProgress());
    try {
      final GeneralResponse<List<Category>> response = await _expensesRepository.getCategories();
      if(response.statusCode == 200){
        if(response.data.isEmpty){
          emit(CategoriesLoadEmpty());
        }
        else{
          emit(CategoriesLoadSuccess(response.data));
        }
      }
      else{
        emit(CategoriesLoadFailure(response.message));
      }
    } catch (error) {
      emit(CategoriesLoadFailure(error.toString()));
    }
  }
}
