import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _userKey = 'user_account';
  static const String _sessionKey = 'is_logged_in';

  Future<bool> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    // Simple storage: username:password
    await prefs.setString(_userKey, '$username:$password');
    return true;
  }

  Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedAccount = prefs.getString(_userKey);
    if (storedAccount == null) return false;

    final parts = storedAccount.split(':');
    if (parts.length == 2 && parts[0] == username && parts[1] == password) {
      await prefs.setBool(_sessionKey, true);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_sessionKey) ?? false;
  }
}
