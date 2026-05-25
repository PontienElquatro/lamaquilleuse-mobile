// lib/features/auth/domain/usecases/register_usecase.dart
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;
  RegisterUseCase(this._repository);

  Future<AuthTokensEntity> call({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  }) => _repository.register(
    email:     email,
    password:  password,
    firstName: firstName,
    lastName:  lastName,
    role:      role,
  );
}
