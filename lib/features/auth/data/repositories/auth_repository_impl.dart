// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';
import '../../../../core/constants/app_constants.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final FlutterSecureStorage _storage;

  AuthRepositoryImpl(this._remote, this._storage);

  @override
  Future<AuthTokensEntity> login(String email, String password) async {
    final tokens = await _remote.login(email, password);
    await saveTokens(tokens.accessToken, tokens.refreshToken);
    await _saveUser(tokens.user as UserModel);
    return tokens;
  }

  @override
  Future<AuthTokensEntity> register({
    required String email, required String password,
    required String firstName, required String lastName, required String role,
  }) async {
    final tokens = await _remote.register(
      email: email, password: password,
      firstName: firstName, lastName: lastName, role: role,
    );
    await saveTokens(tokens.accessToken, tokens.refreshToken);
    await _saveUser(tokens.user as UserModel);
    return tokens;
  }

  @override
  Future<void> logout() async {
    await _remote.logout();
    await clearTokens();
  }

  @override
  Future<void> forgotPassword(String email) => _remote.forgotPassword(email);

  @override
  Future<void> resetPassword(String token, String newPassword) =>
      _remote.resetPassword(token, newPassword);

  @override
  Future<UserEntity?> getCurrentUser() async {
    final json = await _storage.read(key: AppConstants.userKey);
    if (json == null) return null;
    return UserModel.fromJson(jsonDecode(json));
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(key: AppConstants.accessTokenKey);
    return token != null;
  }

  @override
  Future<void> saveTokens(String access, String refresh) async {
    await Future.wait([
      _storage.write(key: AppConstants.accessTokenKey,  value: access),
      _storage.write(key: AppConstants.refreshTokenKey, value: refresh),
    ]);
  }

  @override
  Future<void> clearTokens() async {
    await _storage.deleteAll();
  }

  Future<void> _saveUser(UserModel user) async {
    await _storage.write(key: AppConstants.userKey, value: jsonEncode(user.toJson()));
  }
}
