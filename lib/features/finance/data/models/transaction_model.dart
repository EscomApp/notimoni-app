import 'package:notimoni/features/finance/domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  const TransactionModel({
    required super.id,
    required super.userId,
    required super.type,
    required super.amount,
    required super.categoryId,
    required super.note,
    required super.date,
    required super.inputMethod,
    required super.originType,
    super.originId,
  });

  static TransactionType _typeFrom(dynamic v) =>
      (v?.toString().toLowerCase() == 'income')
          ? TransactionType.income
          : TransactionType.expense;

  static InputMethod _inputMethodFrom(dynamic v) =>
      (v?.toString().toLowerCase() == 'voice')
          ? InputMethod.voice
          : InputMethod.manual;

  static OriginType _originTypeFrom(dynamic v) {
    final s = v?.toString().toLowerCase();
    if (s == 'planned') return OriginType.planned;
    if (s == 'recurring') return OriginType.recurring;
    return OriginType.normal;
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: (json['uuid'] ?? json['id']).toString(),
      userId: (json['user_id'] ?? json['userId']).toString(),
      type: _typeFrom(json['type']),
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      categoryId: (json['category_id'] ?? json['categoryId']).toString(),
      note: (json['note'] ?? '').toString(),
      date: DateTime.parse((json['date'] ?? json['created_at']).toString()),
      inputMethod: _inputMethodFrom(json['input_method']),
      originType: _originTypeFrom(json['origin_type']),
      originId: json['origin_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'amount': amount,
    'category_id': categoryId,
    'note': note,
    'date': date.toIso8601String(),
    'input_method': inputMethod.name,
    'origin_type': originType.name,
    if (originId != null) 'origin_id': originId,
  };
}

