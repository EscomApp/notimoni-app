import 'package:equatable/equatable.dart';

enum TransactionType { income, expense }
enum InputMethod { manual, voice }
enum OriginType { normal, planned, recurring }

class Transaction extends Equatable {
  const Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.date,
    required this.inputMethod,
    required this.originType,
    this.originId,
  });

  final String id;
  final String userId;
  final TransactionType type;
  final double amount;
  final String categoryId;
  final String note;
  final DateTime date;
  final InputMethod inputMethod;
  final OriginType originType;
  final String? originId;

  @override
  List<Object?> get props => [
    id,
    userId,
    type,
    amount,
    categoryId,
    note,
    date,
    inputMethod,
    originType,
    originId,
  ];
}

