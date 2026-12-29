import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/app_constants.dart';
import '../error/exceptions.dart';

/// Wrapper around [FlutterSecureStorage] for encrypted token persistence.
class SecureStorageService {
  const SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  /// [expiresAt] is the server's `tokenExpiresAt`, when it gave one.
  Future<void> saveAccessToken(String token, {String? expiresAt}) async {
    try {
      await _storage.write(key: AppConstants.accessTokenKey, value: token);
      // Writing null removes the time of the token before.
      await _storage.write(key: AppConstants.tokenExpiryKey, value: expiresAt);
    } catch (e) {
      throw CacheException(message: 'Failed to save access token: $e');
    }
  }

  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: AppConstants.accessTokenKey);
    } catch (e) {
      throw CacheException(message: 'Failed to read access token: $e');
    }
  }

  Future<DateTime?> getTokenExpiry() async {
    try {
      final saved = await _storage.read(key: AppConstants.tokenExpiryKey);
      return DateTime.tryParse(saved ?? '');
    } catch (e) {
      throw CacheException(message: 'Failed to read token expiry: $e');
    }
  }

  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: AppConstants.refreshTokenKey, value: token);
    } catch (e) {
      throw CacheException(message: 'Failed to save refresh token: $e');
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: AppConstants.refreshTokenKey);
    } catch (e) {
      throw CacheException(message: 'Failed to read refresh token: $e');
    }
  }

  /// Random id of this installation, never derived from the phone.
  Future<String> getDeviceId() async {
    try {
      final saved = await _storage.read(key: AppConstants.deviceIdKey);
      if (saved != null) return saved;
      final id = _uuid();
      await _storage.write(key: AppConstants.deviceIdKey, value: id);
      return id;
    } catch (e) {
      throw CacheException(message: 'Failed to access device id: $e');
    }
  }

  static String _uuid() {
    final random = Random.secure();
    final b = List<int>.generate(16, (_) => random.nextInt(256));
    b[6] = (b[6] & 0x0f) | 0x40; // version 4
    b[8] = (b[8] & 0x3f) | 0x80; // variant
    final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
    return '${h.substring(0, 8)}-${h.substring(8, 12)}-'
        '${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20)}';
  }

  Future<void> clearTokens() async {
    try {
      await _storage.delete(key: AppConstants.accessTokenKey);
      await _storage.delete(key: AppConstants.tokenExpiryKey);
      await _storage.delete(key: AppConstants.refreshTokenKey);
    } catch (e) {
      throw CacheException(message: 'Failed to clear tokens: $e');
    }
  }
}
