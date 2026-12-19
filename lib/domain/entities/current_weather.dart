import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';

part 'current_weather.freezed.dart';
part 'current_weather.g.dart';

/// Current observed/modeled weather conditions at a location.
@freezed
abstract class CurrentWeather with _$CurrentWeather {
  /// Creates a [CurrentWeather] snapshot.
  const factory CurrentWeather({
    /// Air temperature at 2 meters in Celsius (°C).
    required double temperatureC,

    /// Apparent ("feels like") temperature in Celsius (°C).
    required double apparentTemperatureC,

    /// Relative humidity percentage (0–100).
    required int humidityPercent,

    /// Wind speed at 10 meters in km/h.
    required double windSpeedKmh,

    /// Wind direction in degrees (0–360).
    required int windDirectionDegrees,

    /// Surface atmospheric pressure in hPa.
    required double pressureHpa,

    /// Cloud cover percentage (0–100).
    required int cloudCoverPercent,

    /// Precipitation amount in mm.
    required double precipitationMm,

    /// WMO weather interpretation code (`0–99`).
    required int weatherCode,

    /// Human-readable condition label mapped from [weatherCode].
    required String conditionLabel,

    /// Semantic condition category for theming.
    required WeatherCondition condition,

    /// Normalized icon key accounting for day/night.
    required String iconKey,

    /// Whether it is currently daytime at the location.
    required bool isDay,

    /// Timestamp of the observation.
    required DateTime observedAt,

    /// UV index if available.
    double? uvIndex,

    /// Visibility in meters if available.
    double? visibilityMeters,
  }) = _CurrentWeather;

  /// Creates a [CurrentWeather] from a JSON map.
  factory CurrentWeather.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherFromJson(json);
}
