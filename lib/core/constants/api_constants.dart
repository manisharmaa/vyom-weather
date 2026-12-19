/// API endpoints and HTTP timeout configuration for weather services.
abstract final class ApiConstants {
  /// Open-Meteo Forecast API base URL.
  static const String openMeteoForecastBaseUrl =
      'https://api.open-meteo.com/v1';

  /// Open-Meteo Air Quality API base URL.
  static const String openMeteoAirQualityBaseUrl =
      'https://air-quality-api.open-meteo.com/v1';

  /// Open-Meteo Geocoding API base URL.
  static const String openMeteoGeocodingBaseUrl =
      'https://geocoding-api.open-meteo.com/v1';

  /// Forecast endpoint path.
  static const String forecastPath = '/forecast';

  /// Air quality endpoint path.
  static const String airQualityPath = '/air-quality';

  /// Geocoding search endpoint path.
  static const String geocodingSearchPath = '/search';

  /// Default connection timeout for network requests.
  static const Duration connectTimeout = Duration(seconds: 12);

  /// Default receive timeout for network requests.
  static const Duration receiveTimeout = Duration(seconds: 15);
}
