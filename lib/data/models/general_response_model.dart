import 'package:qaf/domain/entities/general_response.dart';

class GeneralResponseModel<T> extends GeneralResponse<T>{
  const GeneralResponseModel({
    required final int statusCode,
    required final String message,
    required final T data,
  }) : super(
    statusCode: statusCode,
    message: message,
    data: data
  );

  factory GeneralResponseModel.fromJson(dynamic json, Function(dynamic) create) {
    return GeneralResponseModel<T>(
        statusCode: json['status_code'],
        message: json['message'],
        data: create(json["data"]),
    );
  }
}