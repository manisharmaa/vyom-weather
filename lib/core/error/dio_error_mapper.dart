import 'dart:io';

import 'package:dio/dio.dart';
import 'package:viom/core/error/app_failure.dart';

/// Maps low-level HTTP and [DioException] errors into domain [AppFailure]s.
abstract final class DioErrorMapper {
  /// Converts any [error] caught during a Dio call into an [AppFailure].
  static AppFailure map(Object error) {
    if (error is AppFailure) return error;

    if (error is DioException) {
      return switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.transformTimeout => TimeoutFailure(cause: error),
        DioExceptionType.connectionError => NetworkFailure(cause: error),
        DioExceptionType.badResponse => _mapBadResponse(error),
        DioExceptionType.cancel => const UnknownFailure(
          message: 'Request was cancelled.',
        ),
        DioExceptionType.badCertificate => ServerFailure(
          message: 'Secure connection to the weather server failed.',
          cause: error,
        ),
        DioExceptionType.unknown =>
          error.error is SocketException
              ? NetworkFailure(cause: error)
              : UnknownFailure(cause: error),
      };
    }

    if (error is SocketException) {
      return NetworkFailure(cause: error);
    }

    if (error is FormatException || error is TypeError) {
      return ParsingFailure(cause: error);
    }

    return UnknownFailure(cause: error);
  }

  static AppFailure _mapBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final message = switch (statusCode) {
      400 => 'Invalid location or weather request.',
      401 || 403 => 'Weather service authorization failed.',
      404 => 'Requested weather data was not found.',
      429 => 'Too many weather requests. Please wait a moment.',
      final int code when code >= 500 =>
        'Weather server encountered an issue ($code).',
      _ => 'Weather service returned an unexpected error.',
    };

    return ServerFailure(
      message: message,
      statusCode: statusCode,
      cause: error,
    );
  }
}
