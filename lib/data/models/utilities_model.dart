import 'package:qaf/domain/entities/utilities.dart';

class UtilitiesModel extends Utilities{
  const UtilitiesModel({
    required final double totalAdvance,
    required final double totalExpense,
    required final double availableBalance,
    required final String baseCurrency,
  }) : super(
    totalAdvance: totalAdvance,
    totalExpense: totalExpense,
    availableBalance: availableBalance,
    baseCurrency: baseCurrency,
  );

  factory UtilitiesModel.fromJson(dynamic json) {
    return UtilitiesModel(
      totalAdvance: json['total_advance'],
      totalExpense: json['total_expense'],
      availableBalance: json['available_balance'],
      baseCurrency: json['base_currency'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_advance'] = totalAdvance;
    map['total_expense'] = totalExpense;
    map['available_balance'] = availableBalance;
    map['base_currency'] = baseCurrency;
    return map;
  }
}