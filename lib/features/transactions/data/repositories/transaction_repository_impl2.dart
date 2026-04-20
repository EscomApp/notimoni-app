import 'package:notimoni/features/transactions/data/datasources/transaction_remote_datasource.dart';
import 'package:notimoni/features/transactions/data/repositories/transaction_repository.dart';
import 'package:notimoni/features/transactions/domain/entities/dashboard_stats.dart';

class TransactionRepositoryImpl2 implements TransactionRepository {
  final TransactionRemoteDataSource remote;

  TransactionRepositoryImpl2(this.remote);

  @override
  Future<DashboardStats> getDashboardStats({
    required String userId,
    required String period,
  }) async {
    final data = await remote.getDashboardStats(
      userId: userId,
      period: period,
    );

    return DashboardStats.fromJson(data);
  }
}
