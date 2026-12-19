import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/domain/entities/air_quality.dart';
import 'package:viom/domain/entities/current_weather.dart';
import 'package:viom/domain/entities/daily_forecast.dart';
import 'package:viom/domain/entities/hourly_forecast.dart';

part 'weather_forecast.freezed.dart';
part 'weather_forecast.g.dart';

/// Complete weather bundle for a location (current, hourly, daily, and AQI).
@freezed
abstract class WeatherForecast with _$WeatherForecast {
  /// Creates a [WeatherForecast].
  const factory WeatherForecast({
    /// Latitude of the forecast grid point.
    required double latitude,

    /// Longitude of the forecast grid point.
    required double longitude,

    /// IANA timezone string returned by the provider.
    required String timezone,

    /// UTC offset in seconds for the location.
    required int utcOffsetSeconds,

    /// Current weather conditions.
    required CurrentWeather current,

    /// Hourly forecast entries (typically 24–48 hours).
    required List<HourlyForecast> hourly,

    /// Daily forecast entries (typically 7 days).
    required List<DailyForecast> daily,

    /// UTC timestamp when this forecast was fetched from the network.
    required DateTime fetchedAt,

    /// Optional air quality metrics (null if AQI endpoint failed).
    AirQuality? airQuality,

    /// Whether this forecast was served from local offline cache.
    @Default(false) bool isFromCache,
  }) = _WeatherForecast;

  /// Creates a [WeatherForecast] from a JSON map.
  factory WeatherForecast.fromJson(Map<String, dynamic> json) =>
      _$WeatherForecastFromJson(json);
}
