import 'package:qaf/domain/entities/event.dart';

class EventModel extends Event {
  const EventModel({
    required final String eventId,
    required final String subject,
    required final String status,
    required final String country,
    required final String currency,
    required final double currencyExchange,
  }) : super(
    eventId: eventId,
    subject: subject,
    status: status,
    country: country,
    currency: currency,
    currencyExchange: currencyExchange
  );

  factory EventModel.fromJson(dynamic json) {
    return EventModel(
        eventId: json['event_id'],
        subject: json['subject'],
        status: json['status'],
    country: json['country'],
    currency: json['currency'],
    currencyExchange: json['currency_exchange'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['event_id'] = eventId;
    map['subject'] = subject;
    map['status'] = status;
    map['country'] = country;
    map['currency'] = currency;
    map['currency_exchange'] = currencyExchange;
    return map;
  }

}