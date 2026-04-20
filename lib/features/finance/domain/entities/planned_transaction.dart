import 'package:equatable/equatable.dart';
import 'package:notimoni/features/finance/domain/entities/transaction.dart';

enum PlannedStatus { pending, completed, cancelled }

class PlannedTransaction extends Equatable {
  const PlannedTransaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.plannedDate,
    required this.status,
  });

  final String id;
  final String userId;
  final TransactionType type;
  final double amount;
  final String categoryId;
  final String note;
  final DateTime plannedDate;
  final PlannedStatus status;

  @override
  List<Object?> get props => [
    id,
    userId,
    type,
    amount,
    categoryId,
    note,
    plannedDate,
    status,
  ];
}

