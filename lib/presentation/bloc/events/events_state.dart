part of 'events_cubit.dart';

abstract class EventsState extends Equatable {
  const EventsState();
}

class EventsInitial extends EventsState {
  @override
  List<Object> get props => [];
}
class EventsLoadInProgress extends EventsState {
  @override
  List<Object> get props => [];
}
class EventsLoadSuccess extends EventsState {
  final List<Event> events;
  const EventsLoadSuccess(this.events);
  @override
  List<Object> get props => [events];
}
class EventsLoadEmpty extends EventsState {
  @override
  List<Object> get props => [];
}
class EventsLoadFailure extends EventsState {
  final String error;
  const EventsLoadFailure(this.error);
  @override
  List<Object> get props => [error];
}
