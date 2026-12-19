import 'package:flutter_test/flutter_test.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';

void main() {
  group('WmoWeatherMapper', () {
    test('maps code 0 for day and night', () {
      final day = WmoWeatherMapper.map(0);
      final night = WmoWeatherMapper.map(0, isDay: false);

      expect(day.condition, WeatherCondition.clear);
      expect(day.label, 'Clear Sky');
      expect(day.iconKey, 'clear_day');

      expect(night.condition, WeatherCondition.clear);
      expect(night.label, 'Clear Night');
      expect(night.iconKey, 'clear_night');
    });

    test('maps thunderstorm codes 95, 96, 99', () {
      expect(
        WmoWeatherMapper.map(95).condition,
        WeatherCondition.thunderstorm,
      );
      expect(
        WmoWeatherMapper.map(96).label,
        'Thunderstorm & Hail',
      );
      expect(
        WmoWeatherMapper.map(99).iconKey,
        'thunderstorm',
      );
    });

    test('falls back to unknown for unrecognized WMO codes', () {
      final unknown = WmoWeatherMapper.map(999, isDay: false);
      expect(unknown.condition, WeatherCondition.unknown);
      expect(unknown.label, 'Unknown');
      expect(unknown.iconKey, 'partly_cloudy_night');
    });
  });
}
