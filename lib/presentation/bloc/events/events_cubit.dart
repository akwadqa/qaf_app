import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/events_repository.dart';

part 'events_state.dart';

class EventsCubit extends Cubit<EventsState> {
  EventsCubit(this._eventsRepository) : super(EventsInitial()){
    getEvents();
  }

  final EventsRepository _eventsRepository;

  Future<void> getEvents() async{
    emit(EventsLoadInProgress());
    try {
      final GeneralResponse<List<Event>> response = await _eventsRepository.getEvents();
      if(response.statusCode == 200){
        if(response.data.isEmpty){
          emit(EventsLoadEmpty());
        }
        else{
          emit(EventsLoadSuccess(response.data));
        }
      }
      else{
        emit(EventsLoadFailure(response.message));
      }
    } catch (error) {
      emit(EventsLoadFailure(error.toString()));
    }
  }
}
