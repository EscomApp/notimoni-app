import 'package:notimoni/features/transactions/data/datasources/local_storage_service.dart';
import 'package:notimoni/features/transactions/data/datasources/transaction_remote_datasource.dart';
import 'package:notimoni/features/transactions/domain/entities/dashboard_stats.dart';
import 'package:notimoni/features/transactions/domain/entities/planned_transaction.dart';
import 'package:notimoni/features/transactions/domain/entities/transaction_item.dart';
import 'package:notimoni/features/transactions/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionRemoteDataSource remote;
    // final LocalStorageService local;

    TransactionRepositoryImpl({
      required this.remote,
      // required this.local,
    });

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




  @override
  List<TransactionItem> getTransactions() {
    return LocalStorageService.transactionBox().values
        .map(TransactionItem.fromMap)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  List<PlannedTransaction> getPlannedTransactions() {
    return LocalStorageService.plannedBox().values
        .map(PlannedTransaction.fromMap)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  List<String> getCategories() =>
      LocalStorageService.categoriesBox().values.toList();

  @override
  Map<String, List<String>> getCategoryKeywords() {
    final map = <String, List<String>>{};
    for (final key in LocalStorageService.categoryKeywordsBox().keys) {
      map[key as String] = LocalStorageService.categoryKeywordsBox()
          .get(key)!
          .cast<String>();
    }
    return map;
  }

  @override
  Future<void> saveTransaction(TransactionItem item) async {
    await LocalStorageService.transactionBox().put(item.id, item.toMap());
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await LocalStorageService.transactionBox().delete(id);
  }

  @override
  Future<void> savePlanned(PlannedTransaction item) async {
    await LocalStorageService.plannedBox().put(item.id, item.toMap());
  }

  @override
  Future<void> updatePlanned(PlannedTransaction item) async {
    await LocalStorageService.plannedBox().put(item.id, item.toMap());
  }

  @override
  Future<void> deletePlanned(String id) async {
    await LocalStorageService.plannedBox().delete(id);
  }

  @override
  Future<void> saveCategory(String category, List<String> keywords) async {
    await LocalStorageService.categoriesBox().add(category);
    await LocalStorageService.categoryKeywordsBox().put(category, keywords);
  }


}
