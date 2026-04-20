import 'package:notimoni/features/transactions/data/repositories/transaction_repository.dart';
import 'package:notimoni/features/transactions/domain/entities/dashboard_stats.dart';

class GetDashboardStats {
  final TransactionRepository repository;

  GetDashboardStats(this.repository);

  Future<DashboardStats> call({
    required String userId,
    required String period,
  }) {
    return repository.getDashboardStats(
      userId: userId,
      period: period,
    );
  }
}
