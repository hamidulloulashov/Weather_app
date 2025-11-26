import 'package:shared_preferences/shared_preferences.dart';

class WeatherPrefs {
  static const String _keyCity = 'selected_city';
  static const String _keyDays = 'selected_days';

  static Future<void> saveCity(String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCity, city);
  }

  static Future<String?> getSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCity);
  }

  static Future<void> saveDays(int days) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyDays, days);
  }

  static Future<int> getSavedDays() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyDays) ?? 7; 
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}