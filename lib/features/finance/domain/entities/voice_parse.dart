import 'package:equatable/equatable.dart';
import 'package:notimoni/features/finance/domain/entities/transaction.dart';

class VoiceParseResult extends Equatable {
  const VoiceParseResult({
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.date,
  });

  final TransactionType type;
  final double amount;
  final String categoryId;
  final String note;
  final DateTime date;

  @override
  List<Object?> get props => [type, amount, categoryId, note, date];
}

