import 'dart:convert';

import '../../../core/constants/app_constants.dart';
import '../../../core/storage/local_storage_service.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../models/user_model.dart';

/// Local data source for persisting authentication tokens and cached user profile.
abstract class AuthLocalDataSource {
  Future<void> saveToken(String token, {String? expiresAt});
  Future<void> saveRefreshToken(String token);
  Future<String?> getAccessToken();
  Future<void> saveUser(UserModel user);
  UserModel? getCachedUser();
  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl({
    required this._secureStorage,
    required this._localStorage,
  });

  final SecureStorageService _secureStorage;
  final LocalStorageService _localStorage;

  @override
  Future<void> saveToken(String token, {String? expiresAt}) {
    return _secureStorage.saveAccessToken(token, expiresAt: expiresAt);
  }

  @override
  Future<void> saveRefreshToken(String token) {
    return _secureStorage.saveRefreshToken(token);
  }

  @override
  Future<String?> getAccessToken() {
    return _secureStorage.getAccessToken();
  }

  @override
  Future<void> saveUser(UserModel user) {
    return _localStorage.setString(
      AppConstants.userProfileKey,
      jsonEncode(user.toJson()),
    );
  }

  @override
  UserModel? getCachedUser() {
    final raw = _localStorage.getString(AppConstants.userProfileKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) {
      return UserModel.fromJson(decoded);
    }
    return null;
  }

  @override
  Future<void> clearSession() async {
    await _secureStorage.clearTokens();
    await _localStorage.remove(AppConstants.userProfileKey);
  }
}
