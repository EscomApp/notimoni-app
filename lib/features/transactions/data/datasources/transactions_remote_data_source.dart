import 'package:notimoni/core/network/api_client.dart';
import 'package:notimoni/features/finance/data/models/transaction_model.dart';

class TransactionsRemoteDataSource {
  const TransactionsRemoteDataSource({required ApiClient client}) : _client = client;
  final ApiClient _client;

  Future<List<TransactionModel>> list({int? limit, int? offset}) async {
    final res = await _client.get<List<dynamic>>(
      '/transactions/list',
      queryParameters: {
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      },
    );
    final data = res.data ?? const [];
    return data
        .whereType<Map>()
        .map((e) => TransactionModel.fromJson(e.cast<String, dynamic>()))
        .toList();
  }

  Future<TransactionModel> create(TransactionModel body) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/transactions/create',
      data: body.toJson(),
    );
    return TransactionModel.fromJson(res.data ?? const {});
  }

  Future<void> delete({required String id}) async {
    await _client.delete<void>(
      '/transactions/delete',
      data: {'id': id},
    );
  }
}

