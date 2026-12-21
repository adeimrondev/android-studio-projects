import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String nameKey = 'user_name';
  static const String darkModeKey = 'is_dark_mode';

  static Future<void> saveName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(nameKey, name);
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(nameKey) ?? '';
  }

  static Future<void> deleteName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(nameKey);
  }

  static Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(darkModeKey, isDark);
  }

  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(darkModeKey) ?? false;
  }
}