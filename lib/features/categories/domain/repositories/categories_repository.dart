import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/categories/domain/entities/category.dart';

abstract interface class CategoriesRepository {
  Future<Result<List<Category>>> list();
  Future<Result<Category>> create({
    required String label,
    required String iconUrl,
  });
  Future<Result<Category>> update({
    required String id,
    required String label,
    required String iconUrl,
  });
  Future<Result<void>> delete({required String id});
}

