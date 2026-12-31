import 'package:shared_preferences/shared_preferences.dart';

abstract class Preferences {
  static Future<void> savePreferences(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    switch (value) {
      case bool():
        await prefs.setBool(key, value);
      case String():
        await prefs.setString(key, value);
      case double():
        await prefs.setDouble(key, value);
    }
  }

  static Future<T?> loadPreferences<T>(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.get(key);
    if (value is T) {
      return value;
    }
    return null;
  }
}
