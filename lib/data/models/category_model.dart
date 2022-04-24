import 'package:qaf/domain/entities/category.dart';

class CategoryModel extends Category{
  const CategoryModel({required final String expenseClaimTypeId}) : super(expenseClaimTypeId: expenseClaimTypeId);

  factory CategoryModel.fromJson(dynamic json) {
    return CategoryModel(
        expenseClaimTypeId: json['expense_claim_type_id']
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['expense_claim_type_id'] = expenseClaimTypeId;
    return map;
  }
}