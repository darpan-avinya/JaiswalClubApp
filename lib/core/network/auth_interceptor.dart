import 'package:dio/dio.dart';

import '../storage/secure_storage_service.dart';

/// Callback invoked when the session cannot be renewed.
typedef OnUnauthorizedCallback = void Function();

/// Adds the bearer token. An expired one is renewed first, because some
/// endpoints do not reject it but quietly answer as for a guest (phone numbers
/// come back empty). When the token is rejected, gets a new one once and
/// repeats the request.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._secureStorage,
    required this._renewToken,
    this.onUnauthorized,
  });

  static const _retried = 'retried';

  final SecureStorageService _secureStorage;

  /// Returns a new token, or `null` if the user has to sign in again. Throws if
  /// it could not find out, for example when offline.
  final Future<String?> Function() _renewToken;
  final OnUnauthorizedCallback? onUnauthorized;

  /// Set by the client that owns this interceptor, to repeat requests.
  late final Dio client;

  /// Shared, so that requests failing together sign in only once.
  Future<String?>? _renewing;

  /// Stops a phone with a wrong clock from renewing before every request.
  DateTime? _renewedEarly;

  /// One renewal for all the requests that ask at the same time.
  Future<String?> _renew() =>
      _renewing ??= _renewToken().whenComplete(() => _renewing = null);

  Future<bool> _expired() async {
    final expiry = await _secureStorage.getTokenExpiry();
    final now = DateTime.now();
    final last = _renewedEarly;
    if (last != null && now.difference(last) < const Duration(minutes: 1)) {
      return false;
    }
    // A little early, so it does not expire on the way.
    return expiry != null &&
        now.add(const Duration(seconds: 30)).isAfter(expiry);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    var token = await _secureStorage.getAccessToken();
    if (token != null && token.isNotEmpty && await _expired()) {
      try {
        token = await _renew();
        if (token == null) {
          await _secureStorage.clearTokens();
          onUnauthorized?.call();
        } else {
          _renewedEarly = DateTime.now();
        }
      } on Exception {
        // Offline, for example: the old token goes, and fails as it would.
      }
    }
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
    final request = err.requestOptions;
    final body = err.response?.data;
    // A wrong OTP is also a 401, and must not end the session.
    final tokenRejected =
        err.response?.statusCode == 401 &&
        body is Map &&
        body['code'] == 'UNAUTHORIZED' &&
        request.headers.containsKey('Authorization');
    // The API also answers 401 for unknown paths, so a second rejection of the
    // same request is passed on without signing the user out.
    if (!tokenRejected || request.extra[_retried] == true) {
      return handler.next(err);
    }

    final String? token;
    try {
      final saved = await _secureStorage.getAccessToken();
      // Another request may have renewed it while this one was on its way.
      token =
          saved != null && request.headers['Authorization'] != 'Bearer $saved'
          ? saved
          : await _renew();
    } on Exception {
      return handler.next(err);
    }
    if (token == null) {
      await _secureStorage.clearTokens();
      onUnauthorized?.call();
      return handler.next(err);
    }

    request.extra[_retried] = true;
    final data = request.data;
    if (data is FormData) request.data = data.clone();
    try {
      handler.resolve(await client.fetch<dynamic>(request));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
