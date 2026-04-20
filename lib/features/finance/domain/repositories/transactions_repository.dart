import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/finance/domain/entities/transaction.dart';

abstract interface class TransactionsRepository {
  Future<Result<List<Transaction>>> list({int? limit, int? offset});
  Future<Result<Transaction>> create({
    required TransactionType type,
    required double amount,
    required String categoryId,
    required String note,
    required DateTime date,
    InputMethod inputMethod,
    OriginType originType,
    String? originId,
  });
  Future<Result<void>> delete({required String id});
}

