/// Base exception for all data-layer errors.
sealed class AppException implements Exception {
  const AppException({required this.message, this.statusCode, this.code});

  final String message;
  final int? statusCode;

  /// Error code from the API, such as `OTP_INVALID`.
  final String? code;

  @override
  String toString() =>
      '$runtimeType(message: $message, statusCode: $statusCode)';
}

/// Thrown when the remote server returns an error response.
final class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode, super.code});
}

/// Thrown when there is no internet connection or a network timeout occurs.
final class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection. Please check your network.',
    super.statusCode,
    super.code,
  });
}

/// Thrown when authentication fails or the session has expired (401/403).
final class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Session expired. Please sign in again.',
    super.statusCode = 401,
    super.code,
  });
}

/// Thrown when reading from or writing to local/secure storage fails.
final class CacheException extends AppException {
  const CacheException({
    super.message = 'Failed to access local storage.',
    super.statusCode,
    super.code,
  });
}

/// Thrown when request payload or response parsing fails.
final class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    super.statusCode = 422,
    super.code,
  });
}
