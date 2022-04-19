import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/global/end_points.dart';

abstract class EventsRemoteDataSource{
  Future<Response> getEvents();
}

class EventsRemoteDataSourceImpl implements EventsRemoteDataSource{

  final DioHelper _dioHelper;

  EventsRemoteDataSourceImpl(this._dioHelper);

  @override
  Future<Response> getEvents() async =>
      await _dioHelper.dio.get(EndPoints.getEvents);
}