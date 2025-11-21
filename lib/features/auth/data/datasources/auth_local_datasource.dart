import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// Local datasource for auth using in-memory storage
/// TODO: Replace with proper Isar implementation later
@lazySingleton
class AuthLocalDataSource {
  String? _token;
  UserModel? _user;

  /// Save auth token
  Future<void> saveToken(String token) async {
    try {
      _token = token;
    } catch (e) {
      throw CacheException('Failed to save token: $e');
    }
  }

  /// Get saved token
  Future<String?> getToken() async {
    try {
      return _token;
    } catch (e) {
      throw CacheException('Failed to get token: $e');
    }
  }

  /// Save user data
  Future<void> saveUser(UserModel user) async {
    try {
      _user = user;
    } catch (e) {
      throw CacheException('Failed to save user: $e');
    }
  }

  /// Get saved user data
  Future<UserModel?> getUser() async {
    try {
      return _user;
    } catch (e) {
      throw CacheException('Failed to get user: $e');
    }
  }

  /// Clear all auth data
  Future<void> clearAuth() async {
    try {
      _token = null;
      _user = null;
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
