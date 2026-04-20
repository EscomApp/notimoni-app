import 'package:dio/dio.dart';
import 'package:notimoni/core/error/failure.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/categories/data/datasources/categories_remote_data_source.dart';
import 'package:notimoni/features/categories/data/models/category_model.dart';
import 'package:notimoni/features/categories/domain/entities/category.dart';
import 'package:notimoni/features/categories/domain/repositories/categories_repository.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  const CategoriesRepositoryImpl({required CategoriesRemoteDataSource remote})
    : _remote = remote;

  final CategoriesRemoteDataSource _remote;

  @override
  Future<Result<List<Category>>> list() async {
    try {
      final items = await _remote.list();
      return Ok<List<Category>>(items);
    } on DioException catch (e) {
      return Err<List<Category>>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<List<Category>>(UnknownFailure(message: 'Erreur inconnue'));
    }
  }

  @override
  Future<Result<Category>> create({required String label, required String iconUrl}) async {
    try {
      final created = await _remote.create(
        CategoryModel(id: '0', label: label, iconUrl: iconUrl, type : 'expense'),
      );
      return Ok<Category>(created);
    } on DioException catch (e) {
      return Err<Category>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<Category>(UnknownFailure(message: 'Erreur inconnue'));
    }
  }

  @override
  Future<Result<Category>> update({
    required String id,
    required String label,
    required String iconUrl,
  }) async {
    try {
      final updated = await _remote.update(
        id: id,
        body: CategoryModel(id: id, label: label, iconUrl: iconUrl, type : 'expense'),
      );
      return Ok<Category>(updated);
    } on DioException catch (e) {
      return Err<Category>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<Category>(UnknownFailure(message: 'Erreur inconnue'));
    }
  }

  @override
  Future<Result<void>> delete({required String id}) async {
    try {
      await _remote.delete(id: id);
      return const Ok<void>(null);
    } on DioException catch (e) {
      return Err<void>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<void>(UnknownFailure(message: 'Erreur inconnue'));
    }
  }
}

