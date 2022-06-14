import 'package:qaf/domain/entities/utilities.dart';
import 'package:qaf/domain/entities/version_data.dart';

abstract class UtilitiesRepository{
  Future<Utilities> getUtilities(String event);
  Future<VersionData> getVersionData();
}