import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';
import '../storage/secure_storage_service.dart';
import 'api_endpoints.dart';
import 'api_log_interceptor.dart';

/// Gets a new token with the refresh token, without an OTP. The server gives a
/// new refresh token each time, and ends the session if an old one is sent.
class SessionRenewer {
  SessionRenewer({required this._secureStorage, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConstants.baseUrl,
              connectTimeout: AppConstants.connectTimeout,
              receiveTimeout: AppConstants.receiveTimeout,
            ),
          ) {
    if (kDebugMode) _dio.interceptors.add(ApiLogInterceptor());
  }

  final SecureStorageService _secureStorage;

  // Separate from the main client, so it can never trigger itself.
  final Dio _dio;

  /// Returns the new access token, or `null` if the user has to sign in again
  /// with an OTP. Throws if that is not known, for example when offline.
  Future<String?> renew() async {
    final refreshToken = await _secureStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return null;
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.refresh,
        data: {'refreshToken': refreshToken},
      );
      final data = response.data?['data'] as Map<String, dynamic>?;
      final token = data?['token'] as String?;
      final next = data?['refreshToken'] as String?;
      if (token == null || next == null) return null;
      // First the one that cannot be asked for again.
      await _secureStorage.saveRefreshToken(next);
      await _secureStorage.saveAccessToken(
        token,
        expiresAt: data?['tokenExpiresAt'] as String?,
      );
      return token;
    } on DioException catch (e) {
      // Expired or signed out (401), or blocked (403). Anything else may work
      // next time.
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) return null;
      rethrow;
    }
  }
}
