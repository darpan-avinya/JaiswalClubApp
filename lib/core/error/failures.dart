import 'package:equatable/equatable.dart';

import 'exceptions.dart';

/// Domain/presentation-layer failure representation.
sealed class Failure extends Equatable {
  const Failure({required this.message, this.statusCode, this.code});

  final String message;
  final int? statusCode;
  final String? code;

  @override
  List<Object?> get props => [message, statusCode, code];

  /// Maps a data-layer [AppException] to its corresponding [Failure].
  factory Failure.fromException(AppException exception) {
    return switch (exception) {
      ServerException() => ServerFailure(
        message: exception.message,
        statusCode: exception.statusCode,
        code: exception.code,
      ),
      NetworkException() => NetworkFailure(
        message: exception.message,
        statusCode: exception.statusCode,
        code: exception.code,
      ),
      UnauthorizedException() => UnauthorizedFailure(
        message: exception.message,
        statusCode: exception.statusCode,
        code: exception.code,
      ),
      CacheException() => CacheFailure(
        message: exception.message,
        statusCode: exception.statusCode,
        code: exception.code,
      ),
      ValidationException() => ValidationFailure(
        message: exception.message,
        statusCode: exception.statusCode,
        code: exception.code,
      ),
    };
  }
}

final class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode, super.code});
}

final class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.statusCode, super.code});
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    required super.message,
    super.statusCode,
    super.code,
  });
}

final class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.statusCode, super.code});
}

final class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
    super.statusCode,
    super.code,
  });
}
