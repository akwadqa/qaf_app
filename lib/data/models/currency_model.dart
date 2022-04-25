import 'package:qaf/domain/entities/currency.dart';

class CurrencyModel extends Currency {
  const CurrencyModel({
    required final String currencyId,
    required final String? symbol,
    required final int enabled,
  }) : super(
    currencyId: currencyId,
    symbol: symbol,
    enabled: enabled,
  );

  factory CurrencyModel.fromJson(dynamic json) {
    return CurrencyModel(
        currencyId: json['currency_id'],
        symbol: json['symbol'],
        enabled: json['enabled'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['currency_id'] = currencyId;
    map['symbol'] = symbol;
    map['enabled'] = enabled;
    return map;
  }

}