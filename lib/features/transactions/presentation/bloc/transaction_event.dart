part of 'transaction_bloc.dart';

sealed class TransactionEvent extends Equatable {
  const TransactionEvent();

  @override
  List<Object?> get props => [];
}

class LoadAllData extends TransactionEvent {
  const LoadAllData();
}

/// 🔥 RPC DASHBOARD STATS (NEW)
class LoadDashboardStats extends TransactionEvent {
  const LoadDashboardStats({
    required this.userId,
    required this.period,
  });

  final String userId;
  final String period;

  @override
  List<Object?> get props => [userId, period];
}

class AddTransactionEvent extends TransactionEvent {
  const AddTransactionEvent(this.transaction);
  final TransactionItem transaction;

  @override
  List<Object?> get props => [transaction];
}

class DeleteTransactionEvent extends TransactionEvent {
  const DeleteTransactionEvent(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}

class AddPlannedTransactionEvent extends TransactionEvent {
  const AddPlannedTransactionEvent(this.transaction);
  final PlannedTransaction transaction;

  @override
  List<Object?> get props => [transaction];
}

class MarkPlannedCompletedEvent extends TransactionEvent {
  const MarkPlannedCompletedEvent(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}

class DeletePlannedTransactionEvent extends TransactionEvent {
  const DeletePlannedTransactionEvent(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}

class AddCategoryEvent extends TransactionEvent {
  const AddCategoryEvent({required this.name, required this.keywords});
  final String name;
  final List<String> keywords;

  @override
  List<Object?> get props => [name, keywords];
}
