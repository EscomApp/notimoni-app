part of 'transactions_bloc.dart';

enum TransactionsStatus { idle, loading, success, failure }

class TransactionsState extends Equatable {
  const TransactionsState({
    this.status = TransactionsStatus.idle,
    this.items = const [],
    this.message,
  });

  final TransactionsStatus status;
  final List<Transaction> items;
  final String? message;

  TransactionsState copyWith({
    TransactionsStatus? status,
    List<Transaction>? items,
    String? message,
  }) {
    return TransactionsState(
      status: status ?? this.status,
      items: items ?? this.items,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, items, message];
}

