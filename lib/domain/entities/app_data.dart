import 'package:equatable/equatable.dart';

class AppData extends Equatable{
  String? token;
  String? event;
  String? currency;

  AppData({this.token, this.event, this.currency});

  AppData copyWith({
    String? token,
    String? event,
    String? currency
  }) =>
      AppData(
        token: token ?? this.token,
        event: event ?? this.event,
          currency: currency ?? this.currency
      );

  @override
  List<Object?> get props => [token, event, currency];
}