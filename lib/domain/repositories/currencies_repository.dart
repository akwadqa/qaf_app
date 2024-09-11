import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/general_response.dart';

abstract class CurrenciesRepository{
  Future<GeneralResponse<List<Currency>>> getCurrencies(String event);
}