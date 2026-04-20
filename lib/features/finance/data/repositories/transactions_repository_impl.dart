import 'package:dio/dio.dart';
import 'package:notimoni/core/error/failure.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:notimoni/features/finance/data/models/transaction_model.dart';
import 'package:notimoni/features/finance/domain/entities/transaction.dart';
import 'package:notimoni/features/finance/domain/repositories/transactions_repository.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  const TransactionsRepositoryImpl({required TransactionsRemoteDataSource remote})
    : _remote = remote;

  final TransactionsRemoteDataSource _remote;

  @override
  Future<Result<List<Transaction>>> list({int? limit, int? offset}) async {
    try {
      final items = await _remote.list(limit: limit, offset: offset);
      return Ok<List<Transaction>>(items);
    } on DioException catch (e) {
      return Err<List<Transaction>>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<List<Transaction>>(UnknownFailure(message: 'Erreur inconnue'));
    }
  }

  @override
  Future<Result<Transaction>> create({
    required TransactionType type,
    required double amount,
    required String categoryId,
    required String note,
    required DateTime date,
    InputMethod inputMethod = InputMethod.manual,
    OriginType originType = OriginType.normal,
    String? originId,
  }) async {
    try {
      final created = await _remote.create(
        TransactionModel(
          id: '0',
          userId: '0',
          type: type,
          amount: amount,
          categoryId: categoryId,
          note: note,
          date: date,
          inputMethod: inputMethod,
          originType: originType,
          originId: originId,
        ),
      );
      return Ok<Transaction>(created);
    } on DioException catch (e) {
      return Err<Transaction>(NetworkFailure(message: e.message ?? 'Erreur réseau'));
    } catch (_) {
      return const Err<Transaction>(UnknownFailure(message: 'Erreur inconnue'));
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

