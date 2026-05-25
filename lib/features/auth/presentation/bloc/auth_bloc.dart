import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../data/models/user_model.dart';
import '../../../../core/constants/app_constants.dart';

// ── Events ──────────────────────────────────────────────────────────────
abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override List<Object?> get props => [];
}

class AuthCheckStarted   extends AuthEvent { const AuthCheckStarted(); }
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  const AuthLoginRequested({required this.email, required this.password});
  @override List<Object?> get props => [email, password];
}
class AuthRegisterRequested extends AuthEvent {
  final String email, password, firstName, lastName, role;
  const AuthRegisterRequested({
    required this.email, required this.password,
    required this.firstName, required this.lastName, required this.role,
  });
  @override List<Object?> get props => [email, role];
}
class AuthLogoutRequested extends AuthEvent { const AuthLogoutRequested(); }
class AuthForgotPasswordRequested extends AuthEvent {
  final String email;
  const AuthForgotPasswordRequested(this.email);
  @override List<Object?> get props => [email];
}

// ── States ──────────────────────────────────────────────────────────────
abstract class AuthState extends Equatable {
  const AuthState();
  @override List<Object?> get props => [];
}

class AuthInitial         extends AuthState {}
class AuthLoading         extends AuthState {}
class AuthAuthenticated   extends AuthState {
  final UserModel user;
  const AuthAuthenticated(this.user);
  @override List<Object?> get props => [user];
}
class AuthUnauthenticated extends AuthState {}
class AuthError           extends AuthState {
  final String message;
  const AuthError(this.message);
  @override List<Object?> get props => [message];
}
class AuthForgotPasswordSent extends AuthState {}

// ── BLoC ────────────────────────────────────────────────────────────────
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _storage = const FlutterSecureStorage();

  AuthBloc() : super(AuthInitial()) {
    on<AuthCheckStarted>(_onCheckStarted);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthForgotPasswordRequested>(_onForgotPassword);
  }

  Future<void> _onCheckStarted(AuthCheckStarted _, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final token = await _storage.read(key: AppConstants.accessTokenKey);
      final userData = await _storage.read(key: AppConstants.userKey);
      if (token != null && userData != null) {
        // TODO: valider le token avec l'API
        emit(AuthUnauthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (_) {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      // TODO: appeler AuthRemoteDatasource
      await Future.delayed(const Duration(seconds: 1));
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegisterRequested(AuthRegisterRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogoutRequested(AuthLogoutRequested _, Emitter<AuthState> emit) async {
    await _storage.deleteAll();
    emit(AuthUnauthenticated());
  }

  Future<void> _onForgotPassword(AuthForgotPasswordRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(AuthForgotPasswordSent());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
