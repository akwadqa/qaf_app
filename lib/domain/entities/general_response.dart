import 'package:equatable/equatable.dart';

class GeneralResponse<T> extends Equatable {
  final int statusCode;
  final bool? error;
  final String message;
  final T data;

  const GeneralResponse(
      {required this.statusCode, required this.message, required this.data, required this.error});

  GeneralResponse copyWith({
    int? statusCode,
    bool? error,
    String? message,
    T? data,
  }) =>
      GeneralResponse(
        statusCode: statusCode ?? this.statusCode,
        error: error ?? this.error,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  @override
  List<Object?> get props => [statusCode, message, data, error];
}
