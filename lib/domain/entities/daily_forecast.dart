import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';

part 'daily_forecast.freezed.dart';
part 'daily_forecast.g.dart';

/// Single daily weather forecast summary.
@freezed
abstract class DailyForecast with _$DailyForecast {
  /// Creates a [DailyForecast].
  const factory DailyForecast({
    /// Calendar date for this forecast day.
    required DateTime date,

    /// Maximum temperature in Celsius (°C).
    required double maxTemperatureC,

    /// Minimum temperature in Celsius (°C).
    required double minTemperatureC,

    /// Maximum precipitation probability (0–100).
    required int precipitationProbabilityMax,

    /// WMO weather code (`0–99`).
    required int weatherCode,

    /// Human-readable condition label.
    required String conditionLabel,

    /// Semantic condition category.
    required WeatherCondition condition,

    /// Normalized icon key.
    required String iconKey,

    /// Sunrise timestamp.
    required DateTime sunrise,

    /// Sunset timestamp.
    required DateTime sunset,

    /// Maximum UV index for the day.
    required double uvIndexMax,

    /// Maximum wind speed in km/h.
    required double windSpeedMaxKmh,
  }) = _DailyForecast;

  /// Creates a [DailyForecast] from a JSON map.
  factory DailyForecast.fromJson(Map<String, dynamic> json) =>
      _$DailyForecastFromJson(json);
}
