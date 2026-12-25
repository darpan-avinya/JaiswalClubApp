import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';
import '../error/exceptions.dart';
import 'auth_interceptor.dart';

/// Centralized HTTP client backed by [Dio].
class DioClient {
  DioClient({
    required AuthInterceptor authInterceptor,
    String? Function()? languageCode,
    String? baseUrl,
    HttpClientAdapter? adapter,
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl ?? AppConstants.baseUrl,
           connectTimeout: AppConstants.connectTimeout,
           receiveTimeout: AppConstants.receiveTimeout,
           sendTimeout: AppConstants.sendTimeout,
           headers: const {
             'Content-Type': 'application/json',
             'Accept': 'application/json',
           },
         ),
       ) {
    if (adapter != null) _dio.httpClientAdapter = adapter;
    authInterceptor.client = _dio;
    _dio.interceptors.add(authInterceptor);
    // Ask the API to answer in the language chosen in the app.
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final code = languageCode?.call();
          if (code != null) options.headers['Accept-Language'] = code;
          handler.next(options);
        },
      ),
    );
    // Callers get the `data` of `{success, message, data}` directly.
    _dio.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) {
          final body = response.data;
          if (body is Map<String, dynamic> && body.containsKey('success')) {
            response.data = body['data'];
          }
          handler.next(response);
        },
      ),
    );
    if (kDebugMode) {
      _dio.interceptors.add(
        // Headers and bodies stay out of logs: they carry tokens and OTPs.
        LogInterceptor(requestHeader: false, responseHeader: false),
      );
    }
  }

  final Dio _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  AppException _mapDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkException(
          message: 'Request timed out. Please try again.',
        );
      case DioExceptionType.connectionError:
        return const NetworkException();
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final body = exception.response?.data;
        final map = body is Map<String, dynamic> ? body : const {};
        final message = map['message'] as String? ?? '';
        final code = map['code'] as String?;
        return switch (statusCode) {
          401 || 403 => UnauthorizedException(
            message: message,
            statusCode: statusCode,
            code: code,
          ),
          400 || 422 => ValidationException(
            message: message,
            statusCode: statusCode,
            code: code,
          ),
          _ => ServerException(
            message: message,
            statusCode: statusCode,
            code: code,
          ),
        };
      case DioExceptionType.cancel:
        return const ServerException(message: 'Request was cancelled.');
      case DioExceptionType.badCertificate:
        return const NetworkException(message: 'Invalid SSL certificate.');
      case DioExceptionType.unknown:
        return const NetworkException(
          message: 'An unexpected network error occurred.',
        );
    }
  }
}
