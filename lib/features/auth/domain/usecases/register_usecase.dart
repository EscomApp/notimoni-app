import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';
import 'package:notimoni/features/auth/domain/repositories/auth_repository.dart';

class RegisterParams {
  const RegisterParams({
    required this.email,
    required this.password,
    this.firstName,
    this.lastName,
    this.phoneNumber,
  });

  final String email;
  final String password;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
}

class RegisterUseCase implements UseCase<AuthSession, RegisterParams> {
  const RegisterUseCase({required AuthRepository repository}) : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Result<AuthSession>> call(RegisterParams params) {
    return _repository.register(
      email: params.email,
      password: params.password,
      firstName: params.firstName,
      lastName: params.lastName,
      phoneNumber: params.phoneNumber,
    );
  }
}

