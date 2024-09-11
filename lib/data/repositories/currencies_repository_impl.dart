import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/currencies_remote_data_source.dart';
import 'package:qaf/data/models/currency_model.dart';
import 'package:qaf/data/models/general_response_model.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/currencies_repository.dart';

class CurrenciesRepositoryImpl implements CurrenciesRepository{

  final CurrenciesRemoteDataSource _currenciesRemoteDataSource;

  CurrenciesRepositoryImpl(this._currenciesRemoteDataSource);

  @override
  Future<GeneralResponse<List<Currency>>> getCurrencies(String event) async {
    Response response = await _currenciesRemoteDataSource.getCurrencies(event);
    GeneralResponse<List<Currency>> generalResponse = GeneralResponseModel.fromJson(response.data, (data) => (data as List).map((e) => CurrencyModel.fromJson(e)).toList());
    return generalResponse;
  }
}