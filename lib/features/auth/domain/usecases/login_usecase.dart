// lib/features/auth/domain/usecases/login_usecase.dart
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<AuthTokensEntity> call(String email, String password) =>
      _repository.login(email, password);
}
