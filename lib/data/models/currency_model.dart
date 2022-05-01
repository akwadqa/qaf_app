import 'package:qaf/domain/entities/currency.dart';

class CurrencyModel extends Currency {
  const CurrencyModel({
    required final String currencyId,
    required final String symbol,
    required final double? exchangeRate,
  }) : super(
    currencyId: currencyId,
    symbol: symbol,
    exchangeRate: exchangeRate,
  );

  factory CurrencyModel.fromJson(dynamic json) {
    return CurrencyModel(
        currencyId: json['currency_id'],
        symbol: json['symbol'],
      exchangeRate: json['exchange_rate'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['currency_id'] = currencyId;
    map['symbol'] = symbol;
    map['exchange_rate'] = exchangeRate;
    return map;
  }

}