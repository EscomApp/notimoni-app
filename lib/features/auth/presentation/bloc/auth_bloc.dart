import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/core/usecase/usecase.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';
import 'package:notimoni/features/auth/domain/repositories/auth_repository.dart';
import 'package:notimoni/features/auth/domain/usecases/login_usecase.dart';
import 'package:notimoni/features/auth/domain/usecases/register_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required AuthRepository repository,
  }) : _repository = repository,
       _login = LoginUseCase(repository: repository),
       _register = RegisterUseCase(repository: repository),
       super(const AuthState()) {
    on<AuthRestoreSessionRequested>(_onRestoreSession);
    on<AuthLoginRequested>(_onLogin);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthLogoutRequested>(_onLogout);
  }

  final AuthRepository _repository;
  final LoginUseCase _login;
  final RegisterUseCase _register;

  Future<void> _onRestoreSession(
    AuthRestoreSessionRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.restoring, message: null));
    final session = await _repository.restoreSession();
    if (session != null) {
      emit(state.copyWith(status: AuthStatus.authenticated, session: session));
    } else {
      emit(state.copyWith(status: AuthStatus.idle, session: null));
    }
  }

  Future<void> _onLogin(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    final res = await _login(LoginParams(email: event.email, password: event.password));
    switch (res) {
      case Ok<AuthSession>(value: final session):
        emit(state.copyWith(status: AuthStatus.authenticated, session: session));
      case Err<AuthSession>(failure: final failure):
        emit(state.copyWith(status: AuthStatus.failure, message: failure.message));
    }
  }

  Future<void> _onRegister(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    final res = await _register(
      RegisterParams(
        email: event.email,
        password: event.password,
        firstName: event.firstName,
        lastName: event.lastName,
        phoneNumber: event.phoneNumber,
      ),
    );
    switch (res) {
      case Ok<AuthSession>(value: final session):
        emit(state.copyWith(status: AuthStatus.authenticated, session: session));
      case Err<AuthSession>(failure: final failure):
        emit(state.copyWith(status: AuthStatus.failure, message: failure.message));
    }
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _repository.logout();
    emit(const AuthState(status: AuthStatus.idle, session: null));
  }
}

