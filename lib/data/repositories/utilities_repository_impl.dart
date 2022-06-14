import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/utilities_remote_data_source.dart';
import 'package:qaf/data/models/utilities_model.dart';
import 'package:qaf/domain/entities/utilities.dart';
import 'package:qaf/domain/entities/version_data.dart';
import 'package:qaf/domain/repositories/utilities_repository.dart';

import '../models/version_data_model.dart';

class UtilitiesRepositoryImpl implements UtilitiesRepository{

  final UtilitiesRemoteDataSource _utilitiesRemoteDataSource;

  UtilitiesRepositoryImpl(this._utilitiesRemoteDataSource);

  @override
  Future<Utilities> getUtilities(String event) async {
    Response response = await _utilitiesRemoteDataSource.getUtilities(event);
    Utilities utilities = UtilitiesModel.fromJson(response.data);
    return utilities;
  }

  @override
  Future<VersionData> getVersionData() async {
    Response response = await _utilitiesRemoteDataSource.getVersionData();
    VersionData versionData = VersionDataModel.fromJson(response.data);
    return versionData;
  }
}