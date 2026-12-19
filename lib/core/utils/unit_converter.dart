import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_colors.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/domain/entities/weather_settings.dart';

/// Pure formatting and unit-conversion helpers for weather telemetry.
abstract final class UnitConverter {
  /// Converts Celsius to Fahrenheit.
  static double celsiusToFahrenheit(double celsius) => (celsius * 9 / 5) + 32;

  /// Formats a temperature in [celsius] according to [unit].
  static String formatTemperature(
    double celsius,
    TemperatureUnit unit, {
    bool includeUnit = true,
  }) {
    final value = unit == TemperatureUnit.fahrenheit
        ? celsiusToFahrenheit(celsius)
        : celsius;
    final rounded = value.round();
    if (!includeUnit) return '$rounded°';
    final suffix = unit == TemperatureUnit.fahrenheit ? 'F' : 'C';
    return '$rounded°$suffix';
  }

  /// Formats wind speed from km/h according to [unit].
  static String formatWindSpeed(double kmh, WindSpeedUnit unit) {
    return switch (unit) {
      WindSpeedUnit.kmh => '${kmh.round()} km/h',
      WindSpeedUnit.mph => '${(kmh * 0.621371).round()} mph',
      WindSpeedUnit.ms => '${(kmh / 3.6).toStringAsFixed(1)} m/s',
    };
  }

  /// Converts wind bearing in degrees (`0–360`) to an 8-point cardinal label.
  static String windDirectionCardinal(int degrees) {
    const dirs = <String>['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final normalized = ((degrees % 360) + 360) % 360;
    final index = ((normalized + 22.5) ~/ 45) % 8;
    return dirs[index];
  }

  /// Formats atmospheric pressure from hPa according to [unit].
  static String formatPressure(double hpa, PressureUnit unit) {
    return switch (unit) {
      PressureUnit.hpa => '${hpa.round()} hPa',
      PressureUnit.inHg => '${(hpa * 0.02953).toStringAsFixed(2)} inHg',
    };
  }

  /// Estimates dew point in °C using the Magnus formula.
  static double calculateDewPointC(double tempC, int humidityPercent) {
    final rh = humidityPercent.clamp(1, 100);
    const a = 17.27;
    const b = 237.7;
    final alpha = ((a * tempC) / (b + tempC)) + math.log(rh / 100);
    return (b * alpha) / (a - alpha);
  }

  /// Formats visibility in meters as kilometers (or `--` if unavailable).
  static String formatVisibility(double? meters) {
    if (meters == null) return '10+ km';
    final km = meters / 1000;
    return km >= 10 ? '${km.round()} km' : '${km.toStringAsFixed(1)} km';
  }

  /// Formats a UV index value with a short severity label (e.g. `5 Mod`).
  static String formatUvIndex(double uv) {
    final rounded = uv.round();
    final level = switch (rounded) {
      <= 2 => 'Low',
      <= 5 => 'Mod',
      <= 7 => 'High',
      <= 10 => 'V.High',
      _ => 'Extr',
    };
    return '$rounded $level';
  }

  /// Returns a calm, observational humidity comfort description.
  static String humiditySubtitle(int humidity) => switch (humidity) {
    < 30 => 'Very dry air',
    < 45 => 'Dry & crisp air',
    <= 65 => 'Comfortable',
    <= 80 => 'Slightly humid',
    _ => 'High humidity',
  };

  /// Returns a calm dew-point comfort label.
  static String dewPointSubtitle(double dewPointC) => switch (dewPointC) {
    < 10 => 'Crisp & comfortable',
    < 16 => 'Pleasant air',
    < 20 => 'Noticeably humid',
    _ => 'Muggy conditions',
  };

  /// Returns a short pressure trend/level label.
  static String pressureSubtitle(double hpa) => switch (hpa) {
    < 1005 => 'Low · Unsettled',
    <= 1020 => 'Steady · Normal',
    _ => 'High · Fair',
  };

  /// Maps a WMO [iconKey] to a Material [IconData].
  static IconData iconForKey(String iconKey) {
    return switch (iconKey) {
      'clear_day' => Icons.wb_sunny_outlined,
      'clear_night' => Icons.nights_stay_outlined,
      'partly_cloudy_day' => Icons.wb_cloudy_outlined,
      'partly_cloudy_night' => Icons.nights_stay_outlined,
      'overcast' => Icons.cloud_outlined,
      'fog' => Icons.foggy,
      'drizzle' || 'rain' || 'heavy_rain' => Icons.grain_rounded,
      'snow' => Icons.ac_unit_rounded,
      'thunderstorm' => Icons.thunderstorm_outlined,
      _ => Icons.wb_cloudy_outlined,
    };
  }

  /// Maps a [WeatherCondition] to a semantic accent color.
  static Color colorForCondition(
    WeatherCondition condition,
    ColorScheme scheme,
  ) {
    return switch (condition) {
      WeatherCondition.clear => AppColors.accent,
      WeatherCondition.partlyCloudy => AppColors.accent,
      WeatherCondition.rain ||
      WeatherCondition.drizzle ||
      WeatherCondition.thunderstorm => scheme.primary,
      _ => scheme.secondary,
    };
  }

  /// Builds a calm observational summary sentence for the hero card.
  static String buildWeatherSummary(
    WeatherForecast forecast,
    String cityName,
    WindSpeedUnit windUnit,
  ) {
    final current = forecast.current;
    final wind = formatWindSpeed(current.windSpeedKmh, windUnit);
    final dir = windDirectionCardinal(current.windDirectionDegrees);
    final period = current.isDay ? 'day' : 'evening';
    final conditionLower = current.conditionLabel.toLowerCase();

    return '${current.conditionLabel} $period in $cityName with $wind $dir winds and $conditionLower skies.';
  }
}
