import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_sm_project/features/auth/data/auth_api.dart';
import 'package:riverpod_sm_project/features/auth/data/auth_repository.dart';
import 'package:riverpod_sm_project/features/auth/models/user_model.dart';
import 'package:riverpod_sm_project/shared/providers/loading_provider.dart';

enum AuthStatus { unauthenticated, loading, authenticated, error }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? errorMessage;

  const AuthState({this.status = AuthStatus.unauthenticated, this.user, this.errorMessage});

  AuthState copyWith({AuthStatus? status, UserModel? user, String? errorMessage}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(const AuthApi());
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final Ref _ref;

  AuthNotifier(this._ref, this._repository) : super(const AuthState());

  Future<void> login(String email, String password) async {
    _ref.read(loadingProvider.notifier).state = true;
    state = state.copyWith(status: AuthStatus.loading, errorMessage: null);

    try {
      final user = await _repository.login(email, password);
      state = state.copyWith(status: AuthStatus.authenticated, user: user, errorMessage: null);
    } catch (error) {
      state = state.copyWith(status: AuthStatus.error, errorMessage: error.toString());
    } finally {
      _ref.read(loadingProvider.notifier).state = false;
    }
  }

  Future<void> register(String name, String email, String password) async {
    _ref.read(loadingProvider.notifier).state = true;
    state = state.copyWith(status: AuthStatus.loading, errorMessage: null);

    try {
      final user = await _repository.register(name, email, password);
      state = state.copyWith(status: AuthStatus.authenticated, user: user, errorMessage: null);
    } catch (error) {
      state = state.copyWith(status: AuthStatus.error, errorMessage: error.toString());
    } finally {
      _ref.read(loadingProvider.notifier).state = false;
    }
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref, ref.watch(authRepositoryProvider));
});
