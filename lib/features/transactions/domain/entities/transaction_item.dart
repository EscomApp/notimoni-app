import 'package:equatable/equatable.dart';

enum TransactionType { income, expense }

class TransactionItem extends Equatable {
  const TransactionItem({
    required this.id,
    required this.type,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  });

  final String id;
  final TransactionType type;
  final double amount;
  final String category;
  final String note;
  final DateTime date;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.name,
      'amount': amount,
      'category': category,
      'note': note,
      'date': date.toIso8601String(),
    };
  }

  factory TransactionItem.fromMap(Map<dynamic, dynamic> map) {
    return TransactionItem(
      id: map['id'] as String,
      type: (map['type'] as String) == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      note: map['note'] as String? ?? '',
      date: DateTime.parse(map['date'] as String),
    );
  }

  @override
  List<Object?> get props => [id, type, amount, category, note, date];
}
