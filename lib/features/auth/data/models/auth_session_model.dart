import 'package:notimoni/features/auth/data/models/user_model.dart';
import 'package:notimoni/features/auth/domain/entities/auth_session.dart';

class AuthSessionModel extends AuthSession {
  const AuthSessionModel({
    required super.accessToken,
    required super.refreshToken,
    required super.user,
  });

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final accessToken = json['access_token'] ?? json['accessToken'] ?? '';
    final refreshToken = json['refresh_token'] ?? json['refreshToken'] ?? '';
    final userMap = json['user'];
    return AuthSessionModel(
      accessToken: accessToken.toString() == 'null' ? '' : accessToken.toString(),
      refreshToken: refreshToken.toString() == 'null'
          ? ''
          : refreshToken.toString(),
      user: userMap is Map<String, dynamic>
          ? UserModel.fromJson(userMap)
          : const UserModel(id: '', email: ''),
    );
  }

  Map<String, dynamic> toJson() => {
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'user': (user is UserModel)
        ? (user as UserModel).toJson()
        : UserModel(
            id: user.id,
            email: user.email,
            firstName: user.firstName,
            lastName: user.lastName,
            phoneNumber: user.phoneNumber,
            createdAt: user.createdAt,
          ).toJson(),
  };
}

