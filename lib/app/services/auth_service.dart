import '../data/repositories/auth_repository.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final AuthRepository _repository = AuthRepository();

  Future register({
    required String name,
    required String email,
    required String password,
  }) {
    return _repository.register(
      name: name,
      email: email,
      password: password,
    );
  }

  Future login({
    required String email,
    required String password,
  }) {
    return _repository.login(
      email: email,
      password: password,
    );
  }

  Future logout() {
    return _repository.logout();
  }

  Future forgotPassword(String email) {
    return _repository.forgotPassword(email);
  }

  getCurrentUser() {
    return _repository.getCurrentUser();
  }
}