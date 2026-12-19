/// Semantic weather condition categories mapped from WMO weather codes.
enum WeatherCondition {
  /// Clear sky (WMO 0).
  clear,

  /// Mainly clear or partly cloudy (WMO 1–2).
  partlyCloudy,

  /// Overcast (WMO 3).
  overcast,

  /// Fog or depositing rime fog (WMO 45, 48).
  fog,

  /// Drizzle (WMO 51, 53, 55, 56, 57).
  drizzle,

  /// Rain or rain showers (WMO 61, 63, 65, 66, 67, 80, 81, 82).
  rain,

  /// Snow or snow showers (WMO 71, 73, 75, 77, 85, 86).
  snow,

  /// Thunderstorm with or without hail (WMO 95, 96, 99).
  thunderstorm,

  /// Unrecognized or missing WMO code.
  unknown,
}

/// Metadata describing a mapped WMO weather code.
class WmoWeatherInfo {
  /// Creates a [WmoWeatherInfo].
  const WmoWeatherInfo({
    required this.code,
    required this.condition,
    required this.label,
    required this.iconKey,
  });

  /// Original WMO weather interpretation code.
  final int code;

  /// Semantic condition category for theming and illustrations.
  final WeatherCondition condition;

  /// Short human-readable condition label (e.g., "Partly Cloudy").
  final String label;

  /// Normalized icon key accounting for day/night where applicable.
  final String iconKey;
}

/// Maps Open-Meteo WMO weather codes (`0–99`) to UI-ready labels and icon keys.
abstract final class WmoWeatherMapper {
  /// Maps a WMO [code] and [isDay] flag to a [WmoWeatherInfo].
  static WmoWeatherInfo map(int code, {bool isDay = true}) {
    final daySuffix = isDay ? 'day' : 'night';

    return switch (code) {
      0 => WmoWeatherInfo(
        code: code,
        condition: WeatherCondition.clear,
        label: isDay ? 'Clear Sky' : 'Clear Night',
        iconKey: 'clear_$daySuffix',
      ),
      1 => WmoWeatherInfo(
        code: code,
        condition: WeatherCondition.partlyCloudy,
        label: 'Mainly Clear',
        iconKey: 'partly_cloudy_$daySuffix',
      ),
      2 => WmoWeatherInfo(
        code: code,
        condition: WeatherCondition.partlyCloudy,
        label: 'Partly Cloudy',
        iconKey: 'partly_cloudy_$daySuffix',
      ),
      3 => const WmoWeatherInfo(
        code: 3,
        condition: WeatherCondition.overcast,
        label: 'Overcast',
        iconKey: 'overcast',
      ),
      45 || 48 => const WmoWeatherInfo(
        code: 45,
        condition: WeatherCondition.fog,
        label: 'Foggy',
        iconKey: 'fog',
      ),
      51 || 53 || 55 => const WmoWeatherInfo(
        code: 51,
        condition: WeatherCondition.drizzle,
        label: 'Drizzle',
        iconKey: 'drizzle',
      ),
      56 || 57 => const WmoWeatherInfo(
        code: 56,
        condition: WeatherCondition.drizzle,
        label: 'Freezing Drizzle',
        iconKey: 'drizzle',
      ),
      61 => const WmoWeatherInfo(
        code: 61,
        condition: WeatherCondition.rain,
        label: 'Light Rain',
        iconKey: 'rain',
      ),
      63 => const WmoWeatherInfo(
        code: 63,
        condition: WeatherCondition.rain,
        label: 'Moderate Rain',
        iconKey: 'rain',
      ),
      65 => const WmoWeatherInfo(
        code: 65,
        condition: WeatherCondition.rain,
        label: 'Heavy Rain',
        iconKey: 'heavy_rain',
      ),
      66 || 67 => const WmoWeatherInfo(
        code: 66,
        condition: WeatherCondition.rain,
        label: 'Freezing Rain',
        iconKey: 'rain',
      ),
      71 || 73 || 75 || 77 => const WmoWeatherInfo(
        code: 71,
        condition: WeatherCondition.snow,
        label: 'Snow',
        iconKey: 'snow',
      ),
      80 || 81 || 82 => const WmoWeatherInfo(
        code: 80,
        condition: WeatherCondition.rain,
        label: 'Rain Showers',
        iconKey: 'rain',
      ),
      85 || 86 => const WmoWeatherInfo(
        code: 85,
        condition: WeatherCondition.snow,
        label: 'Snow Showers',
        iconKey: 'snow',
      ),
      95 => const WmoWeatherInfo(
        code: 95,
        condition: WeatherCondition.thunderstorm,
        label: 'Thunderstorm',
        iconKey: 'thunderstorm',
      ),
      96 || 99 => const WmoWeatherInfo(
        code: 96,
        condition: WeatherCondition.thunderstorm,
        label: 'Thunderstorm & Hail',
        iconKey: 'thunderstorm',
      ),
      _ => WmoWeatherInfo(
        code: code,
        condition: WeatherCondition.unknown,
        label: 'Unknown',
        iconKey: 'partly_cloudy_$daySuffix',
      ),
    };
  }
}
