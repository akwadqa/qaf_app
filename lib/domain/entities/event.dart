import 'package:equatable/equatable.dart';

class Event extends Equatable{
  final String eventId;
  final String subject;
  final String status;
  final String country;
  final String currency;
  final double currencyExchange;

  const Event(
      {
      required this.eventId,
      required this.subject,
      required this.status,
      required this.country,
      required this.currency,
      required this.currencyExchange
      });

  Event copyWith({  String? eventId,
    String? subject,
    String? status,
    String? country,
    String? currency,
    double? currencyExchange,
  }) => Event(  eventId: eventId ?? this.eventId,
    subject: subject ?? this.subject,
    status: status ?? this.status,
    country: country ?? this.country,
    currency: currency ?? this.currency,
    currencyExchange: currencyExchange ?? this.currencyExchange,
  );

  @override
  List<Object?> get props => [eventId,
  subject,
  status,
  country,
  currency,
  currencyExchange];
}