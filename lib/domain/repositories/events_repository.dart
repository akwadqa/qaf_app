import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/domain/entities/general_response.dart';

abstract class EventsRepository{
  Future<GeneralResponse<List<Event>>> getEvents();
}