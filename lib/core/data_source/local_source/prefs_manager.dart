import 'package:shared_preferences/shared_preferences.dart';

class PreferencesManager {
  static final PreferencesManager _instance = PreferencesManager._internal();

  factory PreferencesManager() {
    return _instance;
  }

  PreferencesManager._internal();

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  double? getDouble(String key) {
    return _prefs.getDouble(key);
  }

  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  Future<bool> setDouble(String key, double value) async {
    return await _prefs.setDouble(key, value);
  }

  Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }
}

class PrefsKeys {
  static const String onBoardingComplete = 'onBoardingComplete';
  static const String isLoggedIn = 'isLoggedIn';
  static const String userEmail = 'userEmail';
  static const String userName = 'userName';
  static const String userPhone = 'userPhone';
  static const String language = 'language';
  static const String country = 'country';
  static const String profileImage = 'profileImage';
}
