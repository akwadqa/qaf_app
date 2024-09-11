import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/events_remote_data_source.dart';
import 'package:qaf/data/models/event_model.dart';
import 'package:qaf/data/models/general_response_model.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/events_repository.dart';

class EventsRepositoryImpl implements EventsRepository{

  final EventsRemoteDataSource _eventsRemoteDataSource;

  EventsRepositoryImpl(this._eventsRemoteDataSource);

  @override
  Future<GeneralResponse<List<Event>>> getEvents() async {
    Response response = await _eventsRemoteDataSource.getEvents();
    GeneralResponse<List<Event>> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => (data as List).map((e) => EventModel.fromJson(e)).toList());
    return generalResponse;
  }
}