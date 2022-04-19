import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';

class SelectEventCubit extends Cubit<Event?> {
  SelectEventCubit(this._flutterSecureStorage) : super(null);

  final FlutterSecureStorage _flutterSecureStorage;

  void setEvent(Event? event) => emit(event);

  Future<void> saveData() async {
    if(state != null){
      await _flutterSecureStorage.write(key: AppConstants.eventKey, value: state!.subject);
      await _flutterSecureStorage.write(key: AppConstants.currencyKey, value: state!.currency);
    }
  }
}
