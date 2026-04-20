import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';

abstract interface class AuthRepository {
  Future<Result<AuthSession>> login({required String email, required String password});
  Future<Result<AuthSession>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? phoneNumber,
  });
  Future<AuthSession?> restoreSession();
  Future<void> logout();
}

