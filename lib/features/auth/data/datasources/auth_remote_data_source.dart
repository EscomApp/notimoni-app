import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:notimoni/core/network/api_client.dart';
import 'package:notimoni/features/auth/data/models/auth_session_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource({required ApiClient client}) : _client = client;
  final ApiClient _client;

  Future<AuthSessionModel> login({
    required String email,
    required String password,
  }) async {
    final res = await _client.authPost<Map<String, dynamic>>(
      '/token',
      queryParameters: const {'grant_type': 'password'},
      data: {
        'email': email,
        'password': password,
      },
      options: Options(headers: {'Authorization': null}),
    );
    debugPrint('[AUTH][LOGIN][RAW] ${res.data}');
    return AuthSessionModel.fromJson(res.data ?? const {});
  }

  Future<AuthSessionModel> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? phoneNumber,
  }) async {
    final res = await _client.authPost<Map<String, dynamic>>(
      '/signup',
      data: {
        'email': email,
        'password': password,
        'data': {
          if (firstName != null && firstName.isNotEmpty) 'first_name': firstName,
          if (lastName != null && lastName.isNotEmpty) 'last_name': lastName,
          if (phoneNumber != null && phoneNumber.isNotEmpty)
            'phone_number': phoneNumber,
        },
      },
      options: Options(headers: {'Authorization': null}),
    );
    return AuthSessionModel.fromJson(res.data ?? const {});
  }
}

