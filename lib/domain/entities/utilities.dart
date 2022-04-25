import 'package:equatable/equatable.dart';

class Utilities extends Equatable{

  final double totalAdvance;
  final double totalExpense;
  final double availableBalance;

  const Utilities({required this.totalAdvance, required this.totalExpense, required this.availableBalance});

  Utilities copyWith({
    double? totalAdvance,
    double? totalExpense,
    double? availableBalance,
  }) => Utilities(
    totalAdvance: totalAdvance ?? this.totalAdvance,
    totalExpense: totalExpense ?? this.totalExpense,
    availableBalance: availableBalance ?? this.availableBalance,
  );

  @override
  List<Object?> get props => [
    totalAdvance,
    totalExpense,
    availableBalance
  ];
}