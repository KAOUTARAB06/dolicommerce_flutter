import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  static const tokenKey = "token";
  static const platformKey = "platform_url";

  static Future<void> saveToken(String token) async {

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);

  }

  static Future<String?> getToken() async {

    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(tokenKey);

  }

  static Future<void> savePlatform(String url) async {

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(platformKey, url);

  }

  static Future<String?> getPlatform() async {

    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(platformKey);

  }

  static Future<void> logout() async {

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

  }

}