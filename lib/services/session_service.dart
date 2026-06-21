import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static Future<void> saveLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      "isLogin",
      true,
    );
  }

  static Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool("isLogin") ?? false;
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}