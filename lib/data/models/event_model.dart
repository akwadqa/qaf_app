import 'package:qaf/domain/entities/event.dart';

class EventModel extends Event {
  const EventModel({
    required super.eventId,
    required super.subject,
    required super.status,
    required super.country,
    required super.currency,
    required super.currencyExchange,
  });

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
