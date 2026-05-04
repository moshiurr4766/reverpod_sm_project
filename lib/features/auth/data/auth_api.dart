import 'package:riverpod_sm_project/features/auth/models/user_model.dart';

class AuthApi {
  const AuthApi();

  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email == 'user@example.com' && password == 'password') {
      return UserModel(id: '1', name: 'Riverpod User', email: email);
    }

    throw Exception('Invalid credentials');
  }

  Future<UserModel> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(id: '2', name: name, email: email);
  }
}
