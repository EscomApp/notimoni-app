part of 'categories_bloc.dart';

sealed class CategoriesEvent extends Equatable {
  const CategoriesEvent();
  @override
  List<Object?> get props => [];
}

final class CategoriesLoadRequested extends CategoriesEvent {
  const CategoriesLoadRequested();
}

final class CategoryCreateRequested extends CategoriesEvent {
  const CategoryCreateRequested({required this.label, required this.iconUrl});
  final String label;
  final String iconUrl;

  @override
  List<Object?> get props => [label, iconUrl];
}

final class CategoryUpdateRequested extends CategoriesEvent {
  const CategoryUpdateRequested({
    required this.id,
    required this.label,
    required this.iconUrl,
  });
  final String id;
  final String label;
  final String iconUrl;

  @override
  List<Object?> get props => [id, label, iconUrl];
}

final class CategoryDeleteRequested extends CategoriesEvent {
  const CategoryDeleteRequested(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}

