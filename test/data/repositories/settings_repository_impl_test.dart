import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/data/repositories/settings_repository_impl.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/domain/entities/weather_settings.dart';

void main() {
  group('SettingsRepositoryImpl', () {
    test('returns default WeatherSettings when storage is empty', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final prefs = await SharedPreferences.getInstance();
      final repository = SettingsRepositoryImpl(
        localStorage: LocalStorageService(prefs),
      );

      final result = await repository.loadSettings();
      expect(result, isA<Success<WeatherSettings>>());
      expect(result.dataOrNull, const WeatherSettings());
    });

    test('persists and reloads updated WeatherSettings', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final prefs = await SharedPreferences.getInstance();
      final repository = SettingsRepositoryImpl(
        localStorage: LocalStorageService(prefs),
      );

      const updated = WeatherSettings(
        temperatureUnit: TemperatureUnit.fahrenheit,
        windSpeedUnit: WindSpeedUnit.mph,
        pressureUnit: PressureUnit.inHg,
        themeMode: AppThemeMode.dark,
      );

      await repository.saveSettings(updated);
      final reloaded = await repository.loadSettings();

      expect(reloaded.dataOrNull, updated);
    });
  });
}
