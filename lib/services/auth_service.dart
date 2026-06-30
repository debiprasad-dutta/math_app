class AuthService {
  static const String validUsername = 'admin';
  static const String validPassword = 'password';

  bool authenticate({required String username, required String password}) {
    return username.trim() == validUsername && password == validPassword;
  }
}
