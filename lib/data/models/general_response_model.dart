import 'package:qaf/domain/entities/general_response.dart';

class GeneralResponseModel<T> extends GeneralResponse<T> {
  const GeneralResponseModel({
    required super.statusCode,
    required super.error,
    required super.message,
    required super.data,
  });

  factory GeneralResponseModel.fromJson(
      dynamic json, Function(dynamic) create) {
    return GeneralResponseModel<T>(
      statusCode: json['status_code'],
      error: json['error'],
      message: json['message'],
      data: create(json["data"]),
    );
  }
}
