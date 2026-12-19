import 'package:viom/core/utils/result.dart';
import 'package:viom/domain/entities/weather_forecast.dart';

/// Contract for fetching and caching live weather forecasts.
abstract interface class WeatherRepository {
  /// Fetches current, hourly, daily, and air-quality weather data for the
  /// given [latitude] and [longitude].
  ///
  /// When [forceRefresh] is `false` and a fresh cached forecast exists,
  /// implementations may return cached data. If a network request fails and a
  /// stale cache exists, implementations should fall back to the cached
  /// forecast marked with `isFromCache: true`.
  Future<Result<WeatherForecast>> getWeather({
    required double latitude,
    required double longitude,
    bool forceRefresh = false,
  });

  /// Returns the locally cached [WeatherForecast] for [latitude]/[longitude],
  /// or `null` if no cache entry exists.
  Future<WeatherForecast?> getCachedWeather({
    required double latitude,
    required double longitude,
  });
}
