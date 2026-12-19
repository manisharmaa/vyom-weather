import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:viom/core/config/env_config.dart';
import 'package:viom/core/constants/api_constants.dart';

/// Factory and wrapper around [Dio] with standardized timeouts and logging.
class DioClient {
  /// Creates a [DioClient], optionally accepting a custom [Dio] instance for
  /// testing or specialized configurations.
  DioClient({Dio? dio}) : _dio = dio ?? _createDefaultDio();

  final Dio _dio;

  /// Underlying configured [Dio] instance.
  Dio get instance => _dio;

  static Dio _createDefaultDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: const <String, String>{
          'Accept': 'application/json',
        },
      ),
    );

    if (kDebugMode && EnvConfig.enableHttpLogs) {
      dio.interceptors.add(
        LogInterceptor(
          requestHeader: false,
          responseHeader: false,
          logPrint: (object) => developer.log(
            object.toString(),
            name: 'ViomHttp',
          ),
        ),
      );
    }

    return dio;
  }
}
