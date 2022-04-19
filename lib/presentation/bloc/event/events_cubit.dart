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
    _eventsRepository.getEvents();
    emit(EventsLoadInProgress());
    try {
      final GeneralResponse<List<Event>> response = await _eventsRepository.getEvents();
      emit(EventsLoadSuccess(response.data));
    } catch (error) {
      emit(EventsLoadFailure(error.toString()));
    }
  }
}
