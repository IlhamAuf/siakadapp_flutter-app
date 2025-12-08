import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// Local datasource for auth using SharedPreferences for persistent storage
@lazySingleton
class AuthLocalDataSource {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';

  final SharedPreferences _prefs;

  AuthLocalDataSource(this._prefs);

  /// Save auth token
  Future<void> saveToken(String token) async {
    try {
      await _prefs.setString(_tokenKey, token);
    } catch (e) {
      throw CacheException('Failed to save token: $e');
    }
  }

  /// Get saved token
  Future<String?> getToken() async {
    try {
      return _prefs.getString(_tokenKey);
    } catch (e) {
      throw CacheException('Failed to get token: $e');
    }
  }

  /// Save user data
  Future<void> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _prefs.setString(_userKey, userJson);
    } catch (e) {
      throw CacheException('Failed to save user: $e');
    }
  }

  /// Get saved user data
  Future<UserModel?> getUser() async {
    try {
      final userJson = _prefs.getString(_userKey);
      if (userJson == null) return null;
      
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    } catch (e) {
      throw CacheException('Failed to get user: $e');
    }
  }

  /// Clear all auth data
  Future<void> clearAuth() async {
    try {
      await _prefs.remove(_tokenKey);
      await _prefs.remove(_userKey);
    } catch (e) {
      throw CacheException('Failed to clear auth: $e');
    }
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
