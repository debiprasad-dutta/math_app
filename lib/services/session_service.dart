import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  SessionService(this._preferences);

  static const String _isLoggedInKey = 'is_logged_in';

  final SharedPreferences _preferences;

  bool get isLoggedIn => _preferences.getBool(_isLoggedInKey) ?? false;

  Future<void> saveLoginSession() async {
    await _preferences.setBool(_isLoggedInKey, true);
  }

  Future<void> clearLoginSession() async {
    await _preferences.remove(_isLoggedInKey);
  }
}
