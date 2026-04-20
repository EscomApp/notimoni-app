part of 'categories_bloc.dart';

enum CategoriesStatus { idle, loading, success, failure }

class CategoriesState extends Equatable {
  const CategoriesState({
    this.status = CategoriesStatus.idle,
    this.items = const [],
    this.message,
  });

  final CategoriesStatus status;
  final List<Category> items;
  final String? message;

  CategoriesState copyWith({
    CategoriesStatus? status,
    List<Category>? items,
    String? message,
  }) {
    return CategoriesState(
      status: status ?? this.status,
      items: items ?? this.items,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, items, message];
}

