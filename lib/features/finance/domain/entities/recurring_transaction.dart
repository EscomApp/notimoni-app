import 'package:equatable/equatable.dart';

enum RecurringFrequency { daily, monthly }

class RecurringTransaction extends Equatable {
  const RecurringTransaction({
    required this.id,
    required this.userId,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.frequency,
    required this.startDate,
    this.lastGeneratedAt,
    required this.isActive,
  });

  final String id;
  final String userId;
  final double amount;
  final String categoryId;
  final String note;
  final RecurringFrequency frequency;
  final DateTime startDate;
  final DateTime? lastGeneratedAt;
  final bool isActive;

  @override
  List<Object?> get props => [
    id,
    userId,
    amount,
    categoryId,
    note,
    frequency,
    startDate,
    lastGeneratedAt,
    isActive,
  ];
}

