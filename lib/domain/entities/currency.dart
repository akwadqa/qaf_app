import 'package:equatable/equatable.dart';

class Currency extends Equatable{

  final String currencyId;
  final String? symbol;
  final int enabled;

  const Currency({required this.currencyId, required this.symbol, required this.enabled});

  Currency copyWith({
    String? currencyId,
    String? symbol,
    int? enabled,
  }) => Currency(
    currencyId: currencyId ?? this.currencyId,
    symbol: symbol ?? this.symbol,
    enabled: enabled ?? this.enabled,
  );

  @override
  List<Object?> get props => [
    currencyId,
    symbol,
    enabled,
  ];
}