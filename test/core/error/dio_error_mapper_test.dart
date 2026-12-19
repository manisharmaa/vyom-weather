import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/error/dio_error_mapper.dart';
import 'package:viom/core/utils/result.dart';

void main() {
  group('DioErrorMapper', () {
    final requestOptions = RequestOptions(path: '/forecast');

    test('maps timeout exceptions to TimeoutFailure', () {
      final error = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.receiveTimeout,
      );

      expect(DioErrorMapper.map(error), isA<TimeoutFailure>());
    });

    test('maps connection errors to NetworkFailure', () {
      final error = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionError,
      );

      expect(DioErrorMapper.map(error), isA<NetworkFailure>());
    });

    test('maps HTTP 503 badResponse to ServerFailure with statusCode', () {
      final error = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<void>(
          requestOptions: requestOptions,
          statusCode: 503,
        ),
      );

      final mapped = DioErrorMapper.map(error);
      expect(mapped, isA<ServerFailure>());
      expect((mapped as ServerFailure).statusCode, 503);
    });

    test('maps SocketException to NetworkFailure', () {
      const error = SocketException('Failed host lookup');
      expect(DioErrorMapper.map(error), isA<NetworkFailure>());
    });

    test('maps FormatException to ParsingFailure', () {
      const error = FormatException('Unexpected character');
      expect(DioErrorMapper.map(error), isA<ParsingFailure>());
    });
  });

  group('Result', () {
    test('Success exposes data and null failure', () {
      const result = Success<int>(42);
      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull, 42);
      expect(result.failureOrNull, isNull);
    });

    test('FailureResult exposes failure and null data', () {
      const result = FailureResult<int>(NetworkFailure());
      expect(result.isSuccess, isFalse);
      expect(result.dataOrNull, isNull);
      expect(result.failureOrNull, isA<NetworkFailure>());
    });
  });
}
