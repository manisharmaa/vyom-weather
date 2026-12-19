import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';

part 'hourly_forecast.freezed.dart';
part 'hourly_forecast.g.dart';

/// Single hourly weather forecast data point.
@freezed
abstract class HourlyForecast with _$HourlyForecast {
  /// Creates an [HourlyForecast].
  const factory HourlyForecast({
    /// Local or UTC timestamp for this hour.
    required DateTime time,

    /// Temperature in Celsius (°C).
    required double temperatureC,

    /// Apparent temperature in Celsius (°C).
    required double apparentTemperatureC,

    /// Probability of precipitation (0–100).
    required int precipitationProbability,

    /// WMO weather code (`0–99`).
    required int weatherCode,

    /// Human-readable condition label.
    required String conditionLabel,

    /// Semantic condition category.
    required WeatherCondition condition,

    /// Normalized icon key.
    required String iconKey,

    /// Whether this hour is during daytime.
    required bool isDay,

    /// Wind speed in km/h.
    required double windSpeedKmh,
  }) = _HourlyForecast;

  /// Creates an [HourlyForecast] from a JSON map.
  factory HourlyForecast.fromJson(Map<String, dynamic> json) =>
      _$HourlyForecastFromJson(json);
}
