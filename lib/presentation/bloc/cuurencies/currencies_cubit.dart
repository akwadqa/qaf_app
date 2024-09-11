import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/currencies_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';

part 'currencies_state.dart';

class CurrenciesCubit extends Cubit<CurrenciesState> {
  CurrenciesCubit(this._currenciesRepository, this._appDataCubit) : super(CurrenciesInitial()){
    getCurrencies();
  }

  final CurrenciesRepository _currenciesRepository;

  final AppDataCubit _appDataCubit;

  Future<void> getCurrencies() async{
    emit(CurrenciesLoadInProgress());
    try {
      final GeneralResponse<List<Currency>> response = await _currenciesRepository.getCurrencies(_appDataCubit.state.event!.eventId);
      if(response.error != true){
        if(response.data.isEmpty){
          emit(CurrenciesLoadEmpty());
        }
        else{
          emit(CurrenciesLoadSuccess(response.data));
        }
      }
      else{
        emit(CurrenciesLoadFailure(response.message));
      }
    } catch (error) {
      emit(CurrenciesLoadFailure(error.toString()));
    }
  }
}
