import 'package:supabase_flutter/supabase_flutter.dart';

class TransactionRemoteDataSource {
  final SupabaseClient client;

  TransactionRemoteDataSource(this.client);

  Future<Map<String, dynamic>> getDashboardStats({
    required String userId,
    required String period, // day | month | all
  }) async {
    try {
      print('🚀 [RPC] get_dashboard_stats called');
      print('👉 userId: $userId');
      print('👉 period: $period');

      final response = await client.rpc(
        'get_dashboard_stats',
        params: {
          'p_user_id': userId,
          'p_period': period,
        },
      );

      print('✅ [RPC RESPONSE RAW]');
      print(response);

      final result = Map<String, dynamic>.from(response);

      print('📊 [RPC PARSED]');
      print('income: ${result['total_income']}');
      print('expense: ${result['total_expense']}');
      print('balance: ${result['balance']}');

      return result;
    } catch (e, stack) {
      print('❌ [RPC ERROR]');
      print(e);
      print(stack);

      rethrow;
    }
  }
}
