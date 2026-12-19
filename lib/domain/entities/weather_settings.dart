import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_settings.freezed.dart';
part 'weather_settings.g.dart';

/// Supported temperature display units.
enum TemperatureUnit {
  /// Degrees Celsius (°C).
  celsius,

  /// Degrees Fahrenheit (°F).
  fahrenheit,
}

/// Supported wind speed display units.
enum WindSpeedUnit {
  /// Kilometers per hour (km/h).
  kmh,

  /// Miles per hour (mph).
  mph,

  /// Meters per second (m/s).
  ms,
}

/// Supported atmospheric pressure display units.
enum PressureUnit {
  /// Hectopascals (hPa).
  hpa,

  /// Inches of mercury (inHg).
  inHg,
}

/// User-selectable app theme preference.
enum AppThemeMode {
  /// Follow the operating system theme.
  system,

  /// Force light theme.
  light,

  /// Force dark theme.
  dark,
}

/// Persisted user preferences for units and appearance.
@freezed
abstract class WeatherSettings with _$WeatherSettings {
  /// Creates a [WeatherSettings] instance.
  const factory WeatherSettings({
    @Default(TemperatureUnit.celsius) TemperatureUnit temperatureUnit,
    @Default(WindSpeedUnit.kmh) WindSpeedUnit windSpeedUnit,
    @Default(PressureUnit.hpa) PressureUnit pressureUnit,
    @Default(AppThemeMode.system) AppThemeMode themeMode,
  }) = _WeatherSettings;

  /// Creates a [WeatherSettings] from a JSON map.
  factory WeatherSettings.fromJson(Map<String, dynamic> json) =>
      _$WeatherSettingsFromJson(json);
}
