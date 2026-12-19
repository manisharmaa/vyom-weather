import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:viom/core/constants/storage_keys.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/domain/entities/weather_settings.dart';

/// Local key-value + JSON persistence service backed by [SharedPreferences].
class LocalStorageService {
  /// Creates a [LocalStorageService].
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  /// Reads persisted [WeatherSettings], or returns `null` if unset.
  WeatherSettings? getWeatherSettings() {
    final raw = _prefs.getString(StorageKeys.weatherSettings);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return WeatherSettings.fromJson(decoded);
  }

  /// Persists [settings] as JSON.
  Future<bool> saveWeatherSettings(WeatherSettings settings) {
    final encoded = jsonEncode(settings.toJson());
    return _prefs.setString(StorageKeys.weatherSettings, encoded);
  }

  /// Reads the persisted list of saved [CityLocation]s.
  List<CityLocation> getSavedLocations() {
    final raw = _prefs.getString(StorageKeys.savedLocations);
    if (raw == null || raw.isEmpty) return const <CityLocation>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => CityLocation.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Persists the list of saved [locations].
  Future<bool> saveLocations(List<CityLocation> locations) {
    final encoded = jsonEncode(locations.map((c) => c.toJson()).toList());
    return _prefs.setString(StorageKeys.savedLocations, encoded);
  }

  /// Reads the active [CityLocation], or returns `null` if unset.
  CityLocation? getActiveLocation() {
    final raw = _prefs.getString(StorageKeys.activeLocation);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return CityLocation.fromJson(decoded);
  }

  /// Persists the active [location].
  Future<bool> saveActiveLocation(CityLocation location) {
    final encoded = jsonEncode(location.toJson());
    return _prefs.setString(StorageKeys.activeLocation, encoded);
  }

  /// Reads a cached [WeatherForecast] for [cacheKey], or returns `null`.
  WeatherForecast? getCachedWeather(String cacheKey) {
    final raw = _prefs.getString('${StorageKeys.weatherCachePrefix}$cacheKey');
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return WeatherForecast.fromJson(decoded);
  }

  /// Persists a [WeatherForecast] for [cacheKey].
  Future<bool> saveCachedWeather(String cacheKey, WeatherForecast forecast) {
    final encoded = jsonEncode(forecast.toJson());
    return _prefs.setString(
      '${StorageKeys.weatherCachePrefix}$cacheKey',
      encoded,
    );
  }
}
