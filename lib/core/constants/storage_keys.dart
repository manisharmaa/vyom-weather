/// Keys used for local persistence via SharedPreferences.
abstract final class StorageKeys {
  /// Persisted user settings (units, theme mode).
  static const String weatherSettings = 'viom_weather_settings_v1';

  /// Persisted list of saved/pinned locations.
  static const String savedLocations = 'viom_saved_locations_v1';

  /// Persisted active/last-selected location.
  static const String activeLocation = 'viom_active_location_v1';

  /// Prefix for cached weather payloads keyed by location coordinates.
  static const String weatherCachePrefix = 'viom_weather_cache_v1_';

  /// Flag indicating whether location onboarding was already shown.
  static const String onboardingCompleted = 'viom_onboarding_completed_v1';
}
