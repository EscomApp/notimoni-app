import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/finance/domain/entities/transaction.dart';
import 'package:notimoni/features/finance/domain/repositories/transactions_repository.dart';

part 'transactions_event.dart';
part 'transactions_state.dart';

class TransactionsBloc extends Bloc<TransactionsEvent, TransactionsState> {
  TransactionsBloc({required TransactionsRepository repository})
    : _repository = repository,
      super(const TransactionsState()) {
    on<TransactionsLoadRequested>(_onLoad);
    on<TransactionCreateRequested>(_onCreate);
    on<TransactionDeleteRequested>(_onDelete);
  }

  final TransactionsRepository _repository;

  Future<void> _onLoad(
    TransactionsLoadRequested event,
    Emitter<TransactionsState> emit,
  ) async {
    emit(state.copyWith(status: TransactionsStatus.loading, message: null));
    final res = await _repository.list(limit: event.limit, offset: event.offset);
    switch (res) {
      case Ok<List<Transaction>>(value: final items):
        emit(state.copyWith(status: TransactionsStatus.success, items: items));
      case Err<List<Transaction>>(failure: final failure):
        emit(state.copyWith(status: TransactionsStatus.failure, message: failure.message));
    }
  }

  Future<void> _onCreate(
    TransactionCreateRequested event,
    Emitter<TransactionsState> emit,
  ) async {
    emit(state.copyWith(status: TransactionsStatus.loading, message: null));
    final res = await _repository.create(
      type: event.type,
      amount: event.amount,
      categoryId: event.categoryId,
      note: event.note,
      date: event.date,
      inputMethod: event.inputMethod,
      originType: event.originType,
      originId: event.originId,
    );
    switch (res) {
      case Ok<Transaction>():
        add(const TransactionsLoadRequested());
      case Err<Transaction>(failure: final failure):
        emit(state.copyWith(status: TransactionsStatus.failure, message: failure.message));
    }
  }

  Future<void> _onDelete(
    TransactionDeleteRequested event,
    Emitter<TransactionsState> emit,
  ) async {
    final res = await _repository.delete(id: event.id);
    switch (res) {
      case Ok<void>():
        add(const TransactionsLoadRequested());
      case Err<void>(failure: final failure):
        emit(state.copyWith(status: TransactionsStatus.failure, message: failure.message));
    }
  }
}

