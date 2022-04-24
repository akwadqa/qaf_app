import 'package:qaf/domain/entities/key_details.dart';

class KeyDetailsModel extends KeyDetails {

  const KeyDetailsModel({
    required final String apiSecret,
    required final String apiKey,
  }) : super(
    apiSecret: apiSecret,
    apiKey: apiKey
  );

  factory KeyDetailsModel.fromJson(dynamic json) {
    return KeyDetailsModel(
        apiSecret: json['api_secret'],
        apiKey: json['api_key']
    );
  }
}