import 'package:dio/dio.dart';

import '../storage/secure_storage_service.dart';

/// Callback invoked when an unauthenticated (401) response is received.
typedef OnUnauthorizedCallback = void Function();

/// Dio interceptor that attaches the bearer access token to outgoing requests
/// and clears stored credentials when a 401 response occurs.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this._secureStorage, this.onUnauthorized});

  final SecureStorageService _secureStorage;
  final OnUnauthorizedCallback? onUnauthorized;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await _secureStorage.clearTokens();
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}
