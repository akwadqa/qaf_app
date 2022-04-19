import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/global/app_constants.dart';

class AppDataCubit extends Cubit<AppData> {
  AppDataCubit(this._flutterSecureStorage) : super(AppData());

  final FlutterSecureStorage _flutterSecureStorage;

  Future<void> initial() async {
    final String? token = await _flutterSecureStorage.read(key: AppConstants.tokenKey);
    final String? event = await _flutterSecureStorage.read(key: AppConstants.eventKey);
    final String? currency = await _flutterSecureStorage.read(key: AppConstants.currencyKey);

    AppData appData = AppData(token: token, event: event, currency: currency);
    emit(appData);
  }

  Future<void> setToken(String token) async {
    await _flutterSecureStorage.write(key: AppConstants.tokenKey, value: token);
    emit(state.copyWith(token: token));
  }

  // Future<void> deleteToken() async {
  //   await _flutterSecureStorage.delete(key: AppConstants.tokenKey);
  //   emit(null);
  // }
}
