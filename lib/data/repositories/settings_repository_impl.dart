import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/domain/entities/weather_settings.dart';
import 'package:viom/domain/repositories/settings_repository.dart';

/// Repository for loading and persisting user [WeatherSettings].
class SettingsRepositoryImpl implements SettingsRepository {
  /// Creates a [SettingsRepositoryImpl].
  SettingsRepositoryImpl({required LocalStorageService localStorage})
    : _localStorage = localStorage;

  final LocalStorageService _localStorage;

  @override
  Future<Result<WeatherSettings>> loadSettings() async {
    try {
      final settings =
          _localStorage.getWeatherSettings() ?? const WeatherSettings();
      return Success<WeatherSettings>(settings);
    } on Object catch (error) {
      return FailureResult<WeatherSettings>(CacheFailure(cause: error));
    }
  }

  @override
  Future<Result<void>> saveSettings(WeatherSettings settings) async {
    try {
      await _localStorage.saveWeatherSettings(settings);
      return const Success<void>(null);
    } on Object catch (error) {
      return FailureResult<void>(CacheFailure(cause: error));
    }
  }
}
