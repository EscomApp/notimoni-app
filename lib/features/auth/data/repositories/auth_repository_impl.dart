import 'package:dio/dio.dart';
import 'package:notimoni/core/error/failure.dart';
import 'package:notimoni/core/network/token_storage.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:notimoni/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:notimoni/features/auth/data/models/auth_session_model.dart';
import 'package:notimoni/features/auth/data/models/user_model.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';
import 'package:notimoni/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required TokenStorage tokenStorage,
    required AuthLocalDataSource local,
  }) : _remote = remote,
       _tokenStorage = tokenStorage,
       _local = local;

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;
  final AuthLocalDataSource _local;

  @override
  Future<Result<AuthSession>> login({
    required String email,
    required String password,
  }) async {
    try {
      final session = await _remote.login(email: email, password: password);
      await _tokenStorage.saveAccessToken(session.accessToken);
      await _tokenStorage.saveRefreshToken(session.refreshToken);
      await _local.saveUserJson(
        UserModel(
          id: session.user.id,
          email: session.user.email,
          firstName: session.user.firstName,
          lastName: session.user.lastName,
          phoneNumber: session.user.phoneNumber,
          createdAt: session.user.createdAt,
        ).toJson(),
      );
      return Ok<AuthSession>(session);
    } on DioException catch (e) {
      return Err<AuthSession>(_mapDioFailure(e));
    } catch (_) {
      return const Err<AuthSession>(
        UnknownFailure(message: 'Une erreur inattendue est survenue'),
      );
    }
  }

  @override
  Future<Result<AuthSession>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? phoneNumber,
  }) async {
    try {
      final session = await _remote.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
      );
      await _tokenStorage.saveAccessToken(session.accessToken);
      await _tokenStorage.saveRefreshToken(session.refreshToken);
      await _local.saveUserJson(
        UserModel(
          id: session.user.id,
          email: session.user.email,
          firstName: session.user.firstName,
          lastName: session.user.lastName,
          phoneNumber: session.user.phoneNumber,
          createdAt: session.user.createdAt,
        ).toJson(),
      );
      return Ok<AuthSession>(session);
    } on DioException catch (e) {
      return Err<AuthSession>(_mapDioFailure(e));
    } catch (_) {
      return const Err<AuthSession>(
        UnknownFailure(message: 'Une erreur inattendue est survenue'),
      );
    }
  }

  @override
  Future<AuthSession?> restoreSession() async {
    final accessToken = await _tokenStorage.readAccessToken();
    final refreshToken = await _tokenStorage.readRefreshToken();
    final userJson = await _local.readUserJson();

    if (accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty ||
        userJson == null) {
      return null;
    }

    return AuthSessionModel(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: UserModel.fromJson(userJson),
    );
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clear();
    await _local.clear();
  }
}

Failure _mapDioFailure(DioException e) {
  if (e.response?.statusCode == 401) {
    return const UnauthorizedFailure(message: 'Non autorisé');
  }
  return NetworkFailure(message: e.message ?? 'Erreur réseau');
}

