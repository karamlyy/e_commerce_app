import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const String _tokenKey = 'auth_token';
  static const String _authPassedKey = 'auth_passed';
  static const String _userIdKey = 'user_id';

  Future<void> setToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  String? getToken() => _prefs.getString(_tokenKey);

  Future<void> setAuthorizationPassed(bool value) async {
    await _prefs.setBool(_authPassedKey, value);
  }

  bool getAuthorizationPassed() => _prefs.getBool(_authPassedKey) ?? false;

  Future<void> setUserId(int id) async {
    await _prefs.setInt(_userIdKey, id);
  }

  int? getUserId() => _prefs.getInt(_userIdKey);
}



