import 'package:equatable/equatable.dart';

class Utilities extends Equatable{

  final double totalAdvance;
  final double totalExpense;
  final double availableBalance;
  final String baseCurrency;

  const Utilities({required this.totalAdvance, required this.totalExpense, required this.availableBalance, required this.baseCurrency});

  Utilities copyWith({
    double? totalAdvance,
    double? totalExpense,
    double? availableBalance,
    String? baseCurrency,
  }) => Utilities(
    totalAdvance: totalAdvance ?? this.totalAdvance,
    totalExpense: totalExpense ?? this.totalExpense,
    availableBalance: availableBalance ?? this.availableBalance,
    baseCurrency: baseCurrency ?? this.baseCurrency,
  );

  @override
  List<Object?> get props => [
    totalAdvance,
    totalExpense,
    availableBalance,
    baseCurrency
  ];
}