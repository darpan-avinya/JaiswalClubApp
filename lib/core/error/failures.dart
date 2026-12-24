import 'package:equatable/equatable.dart';

import 'exceptions.dart';

/// Domain/presentation-layer failure representation.
sealed class Failure extends Equatable {
  const Failure({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];

  /// Maps a data-layer [AppException] to its corresponding [Failure].
  factory Failure.fromException(AppException exception) {
    return switch (exception) {
      ServerException() => ServerFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      ),
      NetworkException() => NetworkFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      ),
      UnauthorizedException() => UnauthorizedFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      ),
      CacheException() => CacheFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      ),
      ValidationException() => ValidationFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      ),
    };
  }
}

final class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

final class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.statusCode});
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({required super.message, super.statusCode});
}

final class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.statusCode});
}

final class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.statusCode});
}
