import 'package:equatable/equatable.dart';
import 'package:ivoire_finance/features/transactions/domain/entities/transaction_item.dart';

class PlannedTransaction extends Equatable {
  const PlannedTransaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
    required this.completed,
  });

  final String id;
  final TransactionType type;
  final double amount;
  final String category;
  final String note;
  final DateTime date;
  final bool completed;

  Map<String, dynamic> toMap() => {
    'id': id,
    'type': type.name,
    'amount': amount,
    'category': category,
    'note': note,
    'date': date.toIso8601String(),
    'completed': completed,
  };

  factory PlannedTransaction.fromMap(Map<dynamic, dynamic> map) {
    return PlannedTransaction(
      id: map['id'] as String,
      type: (map['type'] as String) == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      note: map['note'] as String? ?? '',
      date: DateTime.parse(map['date'] as String),
      completed: map['completed'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [
    id,
    type,
    amount,
    category,
    note,
    date,
    completed,
  ];
}
