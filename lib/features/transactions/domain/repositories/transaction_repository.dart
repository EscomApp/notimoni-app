import 'package:notimoni/features/transactions/domain/entities/dashboard_stats.dart';
import 'package:notimoni/features/transactions/domain/entities/planned_transaction.dart';
import 'package:notimoni/features/transactions/domain/entities/transaction_item.dart';

abstract class TransactionRepository {
  List<TransactionItem> getTransactions();
  List<PlannedTransaction> getPlannedTransactions();
  List<String> getCategories();
  Map<String, List<String>> getCategoryKeywords();
  Future<void> saveTransaction(TransactionItem item);
  Future<void> deleteTransaction(String id);
  Future<void> savePlanned(PlannedTransaction item);
  Future<void> updatePlanned(PlannedTransaction item);
  Future<void> deletePlanned(String id);
  Future<void> saveCategory(String category, List<String> keywords);
   Future<DashboardStats> getDashboardStats({
    required String userId,
    required String period,
  });
}
