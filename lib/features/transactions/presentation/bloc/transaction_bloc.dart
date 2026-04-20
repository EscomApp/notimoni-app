import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/features/transactions/domain/entities/planned_transaction.dart';
import 'package:notimoni/features/transactions/domain/entities/transaction_item.dart';
import 'package:notimoni/features/transactions/domain/repositories/transaction_repository.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  TransactionBloc({required this.repository})
    : super(const TransactionState()) {
    on<LoadAllData>(_onLoadAll);
    on<AddTransactionEvent>(_onAdd);
    on<DeleteTransactionEvent>(_onDelete);
    on<AddPlannedTransactionEvent>(_onAddPlanned);
    on<MarkPlannedCompletedEvent>(_onMarkPlannedDone);
    on<DeletePlannedTransactionEvent>(_onDeletePlanned);
    on<AddCategoryEvent>(_onAddCategory);
    on<LoadDashboardStats>(_onLoadDashboardStats);

  }

  final TransactionRepository repository;

  Future<void> _onLoadAll(
    LoadAllData event,
    Emitter<TransactionState> emit,
  ) async {
    final tx = repository.getTransactions();
    final planned = repository.getPlannedTransactions();
    emit(
      state.copyWith(
        transactions: tx,
        plannedTransactions: planned,
        categories: repository.getCategories(),
        categoryKeywords: repository.getCategoryKeywords(),
      ),
    );
  }

  Future<void> _onAdd(
    AddTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    await repository.saveTransaction(event.transaction);
    add(const LoadAllData());
  }

  Future<void> _onDelete(
    DeleteTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    await repository.deleteTransaction(event.id);
    add(const LoadAllData());
  }

  Future<void> _onAddPlanned(
    AddPlannedTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    await repository.savePlanned(event.transaction);
    add(const LoadAllData());
  }

  Future<void> _onMarkPlannedDone(
    MarkPlannedCompletedEvent event,
    Emitter<TransactionState> emit,
  ) async {
    final planned = state.plannedTransactions.firstWhere(
      (item) => item.id == event.id,
    );
    await repository.updatePlanned(
      PlannedTransaction(
        id: planned.id,
        type: planned.type,
        amount: planned.amount,
        category: planned.category,
        note: planned.note,
        date: planned.date,
        completed: true,
      ),
    );
    await repository.saveTransaction(
      TransactionItem(
        id: _id(),
        type: planned.type,
        amount: planned.amount,
        category: planned.category,
        note: planned.note,
        date: DateTime.now(),
      ),
    );
    add(const LoadAllData());
  }

  Future<void> _onDeletePlanned(
    DeletePlannedTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    await repository.deletePlanned(event.id);
    add(const LoadAllData());
  }

  Future<void> _onAddCategory(
    AddCategoryEvent event,
    Emitter<TransactionState> emit,
  ) async {
    await repository.saveCategory(event.name, event.keywords);
    add(const LoadAllData());
  }

  Future<void> _onLoadDashboardStats(
  LoadDashboardStats event,
  Emitter<TransactionState> emit,
) async {
  emit(state.copyWith(isStatsLoading: true));

  try {
    final stats = await repository.getDashboardStats(
      userId: event.userId,
      period: event.period,
    );

    emit(state.copyWith(
      totalIncome: stats.totalIncome,
      totalExpense: stats.totalExpense,
      balance: stats.balance,
      isStatsLoading: false,
    ));
  } catch (e) {
    emit(state.copyWith(isStatsLoading: false));
  }
}

}

String _id() =>
    '${DateTime.now().microsecondsSinceEpoch}-${Random().nextInt(999)}';


