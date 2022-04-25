import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/utilities.dart';
import 'package:qaf/domain/repositories/utilities_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';

part 'utilities_state.dart';

class UtilitiesCubit extends Cubit<UtilitiesState> {
  UtilitiesCubit(this._utilitiesRepository, this._appDataCubit) : super(UtilitiesInitial()){
    getUtilities();
  }

  final UtilitiesRepository _utilitiesRepository;
  final AppDataCubit _appDataCubit;

  Future<void> getUtilities() async{
    emit(UtilitiesLoadInProgress());
    try {
      final Utilities utilities = await _utilitiesRepository.getUtilities(_appDataCubit.state.event!);
      emit(UtilitiesLoadSuccess(utilities));
    } catch (error, st) {
      print(st);
      emit(UtilitiesLoadFailure(error.toString()));
    }
  }
}
