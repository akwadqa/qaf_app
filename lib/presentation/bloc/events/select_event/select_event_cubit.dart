import 'package:bloc/bloc.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';

class SelectEventCubit extends Cubit<Event?> {
  SelectEventCubit(this._appDataCubit) : super(null);

  final AppDataCubit _appDataCubit;

  void setEvent(Event? event) => emit(event);

  Future<void> saveData() async {
    if(state != null){
      _appDataCubit.setEventAndCurrency(state!.subject, state!.currency);
    }
  }
}
