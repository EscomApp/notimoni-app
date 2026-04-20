import 'package:notimoni/core/network/api_client.dart';
import 'package:notimoni/features/categories/data/models/category_model.dart';

class CategoriesRemoteDataSource {
  const CategoriesRemoteDataSource({required ApiClient client}) : _client = client;
  final ApiClient _client;

  Future<List<CategoryModel>> list() async {
  final res = await _client.get<List<dynamic>>('/categories');

  // 🔥 DEBUG
  print('RAW RESPONSE: ${res}');
  print('STATUS: ${res.statusCode}');

  final data = res.data ?? const [];

  // 🔥 DEBUG détaillé
  for (var item in data) {
    print('ITEM: $item');
  }

  return data
      .whereType<Map>()
      .map((e) => CategoryModel.fromJson(e.cast<String, dynamic>()))
      .toList();
}


  Future<CategoryModel> create(CategoryModel body) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/categories/create',
      data: body.toJson(),
    );
    return CategoryModel.fromJson(res.data ?? const {});
  }

  Future<CategoryModel> update({required String id, required CategoryModel body}) async {
    final res = await _client.put<Map<String, dynamic>>(
      '/categories/update',
      data: {'id': id, ...body.toJson()},
    );
    return CategoryModel.fromJson(res.data ?? const {});
  }

  Future<void> delete({required String id}) async {
    await _client.delete<void>('/categories/delete', data: {'id': id});
  }
}

