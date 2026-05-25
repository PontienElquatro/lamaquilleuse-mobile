import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';

class AuthRemoteDatasource {
  final DioClient _client;
  AuthRemoteDatasource(this._client);

  Future<AuthResponseModel> login(String email, String password) async {
    final res = await _client.dio.post('/auth/login', data: {'email': email, 'password': password});
    return AuthResponseModel.fromJson(res.data);
  }

  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  }) async {
    final res = await _client.dio.post('/auth/register', data: {
      'email': email, 'password': password,
      'firstName': firstName, 'lastName': lastName, 'role': role,
    });
    return AuthResponseModel.fromJson(res.data);
  }

  Future<void> logout() async {
    try { await _client.dio.post('/auth/logout'); } catch (_) {}
  }

  Future<void> forgotPassword(String email) async {
    await _client.dio.post('/auth/forgot-password', data: {'email': email});
  }

  Future<void> resetPassword(String token, String password) async {
    await _client.dio.post('/auth/reset-password', data: {'token': token, 'password': password});
  }
}
