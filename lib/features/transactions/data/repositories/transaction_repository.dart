import 'package:notimoni/features/transactions/domain/entities/dashboard_stats.dart';

abstract class TransactionRepository {
  Future<DashboardStats> getDashboardStats({
    required String userId,
    required String period,
  });
}
