part of 'transactions_bloc.dart';

sealed class TransactionsEvent extends Equatable {
  const TransactionsEvent();
  @override
  List<Object?> get props => [];
}

final class TransactionsLoadRequested extends TransactionsEvent {
  const TransactionsLoadRequested({this.limit, this.offset});
  final int? limit;
  final int? offset;

  @override
  List<Object?> get props => [limit, offset];
}

final class TransactionCreateRequested extends TransactionsEvent {
  const TransactionCreateRequested({
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.date,
    this.inputMethod = InputMethod.manual,
    this.originType = OriginType.normal,
    this.originId,
  });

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

final class TransactionDeleteRequested extends TransactionsEvent {
  const TransactionDeleteRequested(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}



