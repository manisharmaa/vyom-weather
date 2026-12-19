import 'package:viom/core/error/dio_error_mapper.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/data/models/open_meteo_forecast_dto.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/data/services/weather_remote_service.dart';
import 'package:viom/domain/entities/air_quality.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/domain/repositories/weather_repository.dart';

/// Repository coordinating Open-Meteo remote fetches with local forecast cache.
class WeatherRepositoryImpl implements WeatherRepository {
  /// Creates a [WeatherRepositoryImpl].
  WeatherRepositoryImpl({
    required WeatherRemoteService remoteService,
    required LocalStorageService localStorage,
    DateTime Function()? clock,
  }) : _remoteService = remoteService,
       _localStorage = localStorage,
       _clock = clock ?? (() => DateTime.now().toUtc());

  final WeatherRemoteService _remoteService;
  final LocalStorageService _localStorage;
  final DateTime Function() _clock;

  static const Duration _cacheFreshWindow = Duration(minutes: 15);

  /// Generates a stable coordinate cache key rounded to 2 decimal places.
  static String cacheKeyFor(double latitude, double longitude) =>
      '${latitude.toStringAsFixed(2)}_${longitude.toStringAsFixed(2)}';

  @override
  Future<Result<WeatherForecast>> getWeather({
    required double latitude,
    required double longitude,
    bool forceRefresh = false,
  }) async {
    final key = cacheKeyFor(latitude, longitude);
    final now = _clock();

    if (!forceRefresh) {
      final cached = _safeReadCache(key);
      if (cached != null && now.difference(cached.fetchedAt) < _cacheFreshWindow) {
        return Success<WeatherForecast>(cached.copyWith(isFromCache: false));
      }
    }

    try {
      final results = await Future.wait<Object?>(<Future<Object?>>[
        _remoteService.fetchForecast(
          latitude: latitude,
          longitude: longitude,
        ),
        _tryFetchAirQuality(latitude: latitude, longitude: longitude),
      ]);

      final forecastDto = results[0]! as OpenMeteoForecastDto;
      final airQuality = results[1] as AirQuality?;

      final forecast = forecastDto.toDomain(
        fetchedAt: now,
        airQuality: airQuality,
      );

      await _safeWriteCache(key, forecast);
      return Success<WeatherForecast>(forecast);
    } on Object catch (error) {
      final cached = _safeReadCache(key);
      if (cached != null) {
        return Success<WeatherForecast>(cached.copyWith(isFromCache: true));
      }
      return FailureResult<WeatherForecast>(DioErrorMapper.map(error));
    }
  }

  @override
  Future<WeatherForecast?> getCachedWeather({
    required double latitude,
    required double longitude,
  }) async {
    return _safeReadCache(cacheKeyFor(latitude, longitude));
  }

  Future<AirQuality?> _tryFetchAirQuality({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final dto = await _remoteService.fetchAirQuality(
        latitude: latitude,
        longitude: longitude,
      );
      return dto.toDomain();
    } on Object catch (_) {
      // Air quality is supplementary; degrade gracefully without failing forecast.
      return null;
    }
  }

  WeatherForecast? _safeReadCache(String key) {
    try {
      return _localStorage.getCachedWeather(key);
    } on Object catch (_) {
      return null;
    }
  }

  Future<void> _safeWriteCache(String key, WeatherForecast forecast) async {
    try {
      await _localStorage.saveCachedWeather(key, forecast);
    } on Object catch (_) {
      // Cache persistence failure should not block delivering live weather.
    }
  }
}
