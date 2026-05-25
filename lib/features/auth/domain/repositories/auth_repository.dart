// lib/features/auth/domain/repositories/auth_repository.dart
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<AuthTokensEntity> login(String email, String password);
  Future<AuthTokensEntity> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  });
  Future<void>         logout();
  Future<void>         forgotPassword(String email);
  Future<void>         resetPassword(String token, String newPassword);
  Future<UserEntity?>  getCurrentUser();
  Future<bool>         isAuthenticated();
  Future<void>         saveTokens(String access, String refresh);
  Future<void>         clearTokens();
}
