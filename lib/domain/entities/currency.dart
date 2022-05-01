import 'package:equatable/equatable.dart';

class Currency extends Equatable{

  final String currencyId;
  final String symbol;
  final double? exchangeRate;

  const Currency({required this.currencyId, required this.symbol, required this.exchangeRate});

  Currency copyWith({
    String? currencyId,
    String? symbol,
    double? exchangeRate,
  }) => Currency(
    currencyId: currencyId ?? this.currencyId,
    symbol: symbol ?? this.symbol,
    exchangeRate: exchangeRate ?? this.exchangeRate,
  );

  @override
  List<Object?> get props => [
    currencyId,
    symbol,
    exchangeRate,
  ];
}