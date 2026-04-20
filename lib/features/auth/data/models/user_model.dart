import 'package:notimoni/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    super.firstName,
    super.lastName,
    super.phoneNumber,
    super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final createdAt = json['created_at'] ?? json['createdAt'];
    final metadataRaw = json['user_metadata'] ?? json['data'];
    final metadata = metadataRaw is Map
        ? metadataRaw.cast<String, dynamic>()
        : <String, dynamic>{};
    return UserModel(
      id: (json['uuid'] ?? json['id']).toString(),
      email: (json['email'] ?? '').toString(),
      firstName:
          json['first_name']?.toString() ??
          json['firstName']?.toString() ??
          metadata['first_name']?.toString(),
      lastName:
          json['last_name']?.toString() ??
          json['lastName']?.toString() ??
          metadata['last_name']?.toString(),
      phoneNumber:
          json['phone_number']?.toString() ??
          json['phoneNumber']?.toString() ??
          metadata['phone_number']?.toString(),
      createdAt: createdAt is String ? DateTime.tryParse(createdAt) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'uuid': id,
    'email': email,
    if (firstName != null) 'first_name': firstName,
    if (lastName != null) 'last_name': lastName,
    if (phoneNumber != null) 'phone_number': phoneNumber,
    if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
  };
}

