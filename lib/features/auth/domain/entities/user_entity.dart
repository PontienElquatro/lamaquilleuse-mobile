// lib/features/auth/domain/entities/user_entity.dart

class UserEntity {
  final String  id;
  final String  email;
  final String  firstName;
  final String  lastName;
  final String  role;
  final String? avatar;
  final String? city;
  final bool    isEmailVerified;
  final bool    isVerified;

  const UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.avatar,
    this.city,
    required this.isEmailVerified,
    required this.isVerified,
  });

  String get fullName  => '$firstName $lastName';
  bool   get isArtist  => role == 'ARTIST';
  bool   get isClient  => role == 'CLIENT';
}

class AuthTokensEntity {
  final String accessToken;
  final String refreshToken;
  final UserEntity user;

  const AuthTokensEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });
}
