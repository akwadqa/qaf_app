import 'package:equatable/equatable.dart';

class GeneralResponse<T> extends Equatable {
  final int statusCode;
  final String message;
  final T data;

  const GeneralResponse(
      {required this.statusCode, required this.message, required this.data});

  GeneralResponse copyWith({
    int? statusCode,
    String? message,
    T? data,
  }) =>
      GeneralResponse(
        statusCode: statusCode ?? this.statusCode,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  @override
  List<Object?> get props => [statusCode, message, data];
}
