import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class StorageService {
  Future<void> init();
  
  // Authentication
  Future<void> saveAuthToken(String token);
  Future<String?> getAuthToken();
  Future<void> clearAuthToken();
  
  // User ID
  Future<void> saveUserId(String userId);
  Future<String?> getUserId();
  Future<void> clearUserId();
  
  // User preferences
  Future<void> saveUserPreferences(Map<String, dynamic> preferences);
  Future<Map<String, dynamic>?> getUserPreferences();
  Future<void> clearUserPreferences();
  
  // Cache management
  Future<void> cacheData(String key, Map<String, dynamic> data);
  Future<Map<String, dynamic>?> getCachedData(String key);
  Future<void> clearCache();
  
  // Settings
  Future<void> saveSetting(String key, dynamic value);
  Future<T?> getSetting<T>(String key);
  Future<void> clearSettings();
  
  // Clear all data
  Future<void> clearAll();
}

class StorageServiceImpl implements StorageService {
  static const String _authTokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  static const String _userPreferencesKey = 'user_preferences';
  
  late SharedPreferences _prefs;
  late Box _cacheBox;
  late Box _settingsBox;

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    
    _prefs = await SharedPreferences.getInstance();
    _cacheBox = await Hive.openBox('cache');
    _settingsBox = await Hive.openBox('settings');
  }

  @override
  Future<void> saveAuthToken(String token) async {
    await _prefs.setString(_authTokenKey, token);
  }

  @override
  Future<String?> getAuthToken() async {
    return _prefs.getString(_authTokenKey);
  }

  @override
  Future<void> clearAuthToken() async {
    await _prefs.remove(_authTokenKey);
  }

  @override
  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userIdKey, userId);
  }

  @override
  Future<String?> getUserId() async {
    return _prefs.getString(_userIdKey);
  }

  @override
  Future<void> clearUserId() async {
    await _prefs.remove(_userIdKey);
  }

  @override
  Future<void> saveUserPreferences(Map<String, dynamic> preferences) async {
    final jsonString = jsonEncode(preferences);
    await _prefs.setString(_userPreferencesKey, jsonString);
  }

  @override
  Future<Map<String, dynamic>?> getUserPreferences() async {
    final jsonString = _prefs.getString(_userPreferencesKey);
    if (jsonString != null) {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }

  @override
  Future<void> clearUserPreferences() async {
    await _prefs.remove(_userPreferencesKey);
  }

  @override
  Future<void> cacheData(String key, Map<String, dynamic> data) async {
    await _cacheBox.put(key, data);
  }

  @override
  Future<Map<String, dynamic>?> getCachedData(String key) async {
    final data = _cacheBox.get(key);
    if (data != null) {
      return Map<String, dynamic>.from(data);
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await _cacheBox.clear();
  }

  @override
  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  @override
  Future<T?> getSetting<T>(String key) async {
    final value = _settingsBox.get(key);
    if (value is T) {
      return value;
    }
    return null;
  }

  @override
  Future<void> clearSettings() async {
    await _settingsBox.clear();
  }

  @override
  Future<void> clearAll() async {
    await _prefs.clear();
    await _cacheBox.clear();
    await _settingsBox.clear();
  }
}