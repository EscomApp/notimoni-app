import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';
import 'package:notimoni/features/auth/domain/repositories/auth_repository.dart';

class LoginParams {
  const LoginParams({required this.email, required this.password});
  final String email;
  final String password;
}

class LoginUseCase implements UseCase<AuthSession, LoginParams> {
  const LoginUseCase({required AuthRepository repository}) : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Result<AuthSession>> call(LoginParams params) {
    return _repository.login(email: params.email, password: params.password);
  }
}

