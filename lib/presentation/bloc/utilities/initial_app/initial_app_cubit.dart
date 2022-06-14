import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qaf/global/extensions.dart';

import '../../../../domain/entities/version_data.dart';
import '../../../../domain/repositories/utilities_repository.dart';
import '../../app_data/app_data_cubit.dart';

part 'initial_app_state.dart';

class InitialAppCubit extends Cubit<InitialAppState> {
  InitialAppCubit(this._utilitiesRepository, this._appDataCubit) : super(InitialAppInitial()) {
    _initial();
  }

  final AppDataCubit _appDataCubit;
  final UtilitiesRepository _utilitiesRepository;

  bool _isNeedToUpdate = true;

  Future<void> _initial() async {
    //Get locale storage data
    await _appDataCubit.initial();
    //Get app version data
    await getVersionData();
    FlutterNativeSplash.remove();
    await _checkAppVersion();
    if(!_isNeedToUpdate){
      moveToNextScreen();
    }
  }

  void moveToNextScreen(){
    if(_appDataCubit.state.employee != null && _appDataCubit.state.event != null){
      emit(Authenticated());
    }
    else if(_appDataCubit.state.employee != null){
      emit(PartialAuthenticated());
    }
    else{
      emit(Unauthenticated());
    }
  }

  Future<void> _checkAppVersion() async {
    if(state is InitialAppLoadSuccess) {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String version = packageInfo.version;
      if(Platform.isAndroid){
        _compareVersions((state as InitialAppLoadSuccess).versionData.androidApiVersion, version);
      }
      if(Platform.isIOS){
        _compareVersions((state as InitialAppLoadSuccess).versionData.iosApiVersion, version);
      }
    }
  }

  void _compareVersions(String apiVersion, String appVersion){
    if(kDebugMode){
      print('apiVersion: $apiVersion');
      print('appVersion: $appVersion');
    }
    if(apiVersion.versionToInt > appVersion.versionToInt){
      _isNeedToUpdate = true;
    }
    else{
      _isNeedToUpdate = false;
    }
  }

  Future<void> getVersionData() async {
    emit(InitialAppLoadInProgress());
    try {
      final VersionData utilities = await _utilitiesRepository.getVersionData();
      emit(InitialAppLoadSuccess(utilities));
    } catch (error) {
      emit(InitialAppLoadFailure(error.toString()));
    }
  }
}
