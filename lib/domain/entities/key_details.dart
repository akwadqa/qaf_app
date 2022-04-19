import 'package:equatable/equatable.dart';

class KeyDetails extends Equatable {
  final String apiSecret;
  final String apiKey;

  const KeyDetails({required this.apiSecret, required this.apiKey});

  KeyDetails copyWith({
    String? apiSecret,
    String? apiKey,
  }) =>
      KeyDetails(
        apiSecret: apiSecret ?? this.apiSecret,
        apiKey: apiKey ?? this.apiKey,
      );

  @override
  List<Object?> get props => [apiSecret, apiKey];
}
