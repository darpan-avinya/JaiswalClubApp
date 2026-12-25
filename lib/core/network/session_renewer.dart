import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../storage/secure_storage_service.dart';
import 'api_endpoints.dart';

/// Gets a new token from the known phone and device id, without an OTP.
class SessionRenewer {
  SessionRenewer({required this._secureStorage, required this._phone, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConstants.baseUrl,
              connectTimeout: AppConstants.connectTimeout,
              receiveTimeout: AppConstants.receiveTimeout,
            ),
          );

  final SecureStorageService _secureStorage;
  final String? Function() _phone;

  // Separate from the main client, so it can never trigger itself.
  final Dio _dio;

  Future<String?> renew() async {
    final phone = _phone();
    if (phone == null || phone.isEmpty) return null;
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        data: {'phone': phone, 'deviceId': await _secureStorage.getDeviceId()},
      );
      final data = response.data?['data'] as Map<String, dynamic>?;
      // `null` for a device the server no longer knows.
      final token = data?['token'] as String?;
      if (token != null) await _secureStorage.saveAccessToken(token);
      return token;
    } on DioException catch (e) {
      // Blocked or deleted account. Anything else may work next time.
      final status = e.response?.statusCode;
      if (status == 403 || status == 404) return null;
      rethrow;
    }
  }
}
