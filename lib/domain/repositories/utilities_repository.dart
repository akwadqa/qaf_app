import 'package:qaf/domain/entities/utilities.dart';

abstract class UtilitiesRepository{
  Future<Utilities> getUtilities(String event);
}