import 'package:qaf/domain/entities/version_data.dart';

class VersionDataModel extends VersionData {


  const VersionDataModel({required super.androidApiVersion, required super.iosApiVersion, required super.mandatoryToUpdate, required super.appUpdateMessage});

  factory VersionDataModel.fromJson(Map<String, dynamic> json) {
    return VersionDataModel(
      androidApiVersion: json['android_api_version'] as String,
      iosApiVersion: json['ios_api_version'] as String,
      mandatoryToUpdate: json['mandatory_to_update'] as int,
      appUpdateMessage: json['app_update_message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['android_api_version'] = androidApiVersion;
    map['ios_api_version'] = iosApiVersion;
    map['mandatory_to_update'] = mandatoryToUpdate;
    map['app_update_message'] = appUpdateMessage;
    return map;
  }

}