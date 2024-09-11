import 'package:equatable/equatable.dart';

class Category extends Equatable{
  final String expenseClaimTypeId;

  const Category({required this.expenseClaimTypeId});

  Category copyWith({String? expenseClaimTypeId,
  }) => Category(expenseClaimTypeId: expenseClaimTypeId ?? this.expenseClaimTypeId);

  @override
  List<Object?> get props => [expenseClaimTypeId];
}