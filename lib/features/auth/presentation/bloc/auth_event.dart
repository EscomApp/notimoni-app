part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

final class AuthRestoreSessionRequested extends AuthEvent {
  const AuthRestoreSessionRequested();
}

final class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({required this.email, required this.password});
  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

final class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested({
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

  @override
  List<Object?> get props => [email, password, firstName, lastName, phoneNumber];
}

final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

