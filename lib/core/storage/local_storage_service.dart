import 'package:shared_preferences/shared_preferences.dart';

import '../error/exceptions.dart';

/// Wrapper around [SharedPreferences] for non-sensitive key-value persistence.
class LocalStorageService {
  const LocalStorageService(this._preferences);

  final SharedPreferences _preferences;

  Future<void> setString(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } catch (e) {
      throw CacheException(message: 'Failed to save $key: $e');
    }
  }

  String? getString(String key) {
    try {
      return _preferences.getString(key);
    } catch (e) {
      throw CacheException(message: 'Failed to read $key: $e');
    }
  }

  Future<void> setBool(String key, {required bool value}) async {
    try {
      await _preferences.setBool(key, value);
    } catch (e) {
      throw CacheException(message: 'Failed to save $key: $e');
    }
  }

  bool? getBool(String key) {
    try {
      return _preferences.getBool(key);
    } catch (e) {
      throw CacheException(message: 'Failed to read $key: $e');
    }
  }

  Future<void> remove(String key) async {
    try {
      await _preferences.remove(key);
    } catch (e) {
      throw CacheException(message: 'Failed to remove $key: $e');
    }
  }

  Future<void> clear() async {
    try {
      await _preferences.clear();
    } catch (e) {
      throw CacheException(message: 'Failed to clear local storage: $e');
    }
  }
}
