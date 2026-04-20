import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/categories/domain/entities/category.dart';
import 'package:notimoni/features/categories/domain/repositories/categories_repository.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc({required CategoriesRepository repository})
    : _repository = repository,
      super(const CategoriesState()) {
    on<CategoriesLoadRequested>(_onLoad);
    on<CategoryCreateRequested>(_onCreate);
    on<CategoryUpdateRequested>(_onUpdate);
    on<CategoryDeleteRequested>(_onDelete);
  }

  final CategoriesRepository _repository;

  Future<void> _onLoad(
    CategoriesLoadRequested event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(state.copyWith(status: CategoriesStatus.loading, message: null));
    final res = await _repository.list();
    switch (res) {
      case Ok<List<Category>>(value: final items):
        emit(state.copyWith(status: CategoriesStatus.success, items: items));
      case Err<List<Category>>(failure: final failure):
        emit(state.copyWith(status: CategoriesStatus.failure, message: failure.message));
    }
  }

  Future<void> _onCreate(
    CategoryCreateRequested event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(state.copyWith(status: CategoriesStatus.loading, message: null));
    final res = await _repository.create(label: event.label, iconUrl: event.iconUrl);
    switch (res) {
      case Ok<Category>():
        add(const CategoriesLoadRequested());
      case Err<Category>(failure: final failure):
        emit(state.copyWith(status: CategoriesStatus.failure, message: failure.message));
    }
  }

  Future<void> _onUpdate(
    CategoryUpdateRequested event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(state.copyWith(status: CategoriesStatus.loading, message: null));
    final res = await _repository.update(
      id: event.id,
      label: event.label,
      iconUrl: event.iconUrl,
    );
    switch (res) {
      case Ok<Category>():
        add(const CategoriesLoadRequested());
      case Err<Category>(failure: final failure):
        emit(state.copyWith(status: CategoriesStatus.failure, message: failure.message));
    }
  }

  Future<void> _onDelete(
    CategoryDeleteRequested event,
    Emitter<CategoriesState> emit,
  ) async {
    final res = await _repository.delete(id: event.id);
    switch (res) {
      case Ok<void>():
        add(const CategoriesLoadRequested());
      case Err<void>(failure: final failure):
        emit(state.copyWith(status: CategoriesStatus.failure, message: failure.message));
    }
  }
}

