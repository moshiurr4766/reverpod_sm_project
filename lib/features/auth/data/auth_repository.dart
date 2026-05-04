import 'package:riverpod_sm_project/features/auth/data/auth_api.dart';
import 'package:riverpod_sm_project/features/auth/models/user_model.dart';

class AuthRepository {
  final AuthApi _api;

  AuthRepository(this._api);

  Future<UserModel> login(String email, String password) {
    return _api.login(email, password);
  }

  Future<UserModel> register(String name, String email, String password) {
    return _api.register(name, email, password);
  }
}
