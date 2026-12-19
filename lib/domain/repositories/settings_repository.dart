import 'package:viom/core/utils/result.dart';
import 'package:viom/domain/entities/weather_settings.dart';

/// Contract for reading and persisting user unit and theme preferences.
abstract interface class SettingsRepository {
  /// Loads persisted [WeatherSettings], returning defaults if none are saved.
  Future<Result<WeatherSettings>> loadSettings();

  /// Persists updated [settings] to local storage.
  Future<Result<void>> saveSettings(WeatherSettings settings);
}
