import 'package:dio/dio.dart';
import 'package:viom/core/constants/api_constants.dart';
import 'package:viom/data/models/open_meteo_air_quality_dto.dart';
import 'package:viom/data/models/open_meteo_forecast_dto.dart';

/// Remote HTTP service for Open-Meteo Forecast and Air Quality APIs.
class WeatherRemoteService {
  /// Creates a [WeatherRemoteService] backed by [Dio].
  WeatherRemoteService(this._dio);

  final Dio _dio;

  /// Fetches current, hourly, and 7-day daily weather forecasts.
  Future<OpenMeteoForecastDto> fetchForecast({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.openMeteoForecastBaseUrl}${ApiConstants.forecastPath}',
      queryParameters: <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        'current':
            'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,cloud_cover,surface_pressure,wind_speed_10m,wind_direction_10m',
        'hourly':
            'temperature_2m,apparent_temperature,precipitation_probability,weather_code,wind_speed_10m,is_day',
        'daily':
            'weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,precipitation_probability_max,wind_speed_10m_max',
        'timezone': 'auto',
        'forecast_days': 7,
      },
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty forecast response from Open-Meteo.');
    }
    return OpenMeteoForecastDto.fromJson(data);
  }

  /// Fetches current air-quality metrics (US AQI, EU AQI, PM2.5, PM10).
  Future<OpenMeteoAirQualityDto> fetchAirQuality({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.openMeteoAirQualityBaseUrl}${ApiConstants.airQualityPath}',
      queryParameters: <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        'current': 'us_aqi,european_aqi,pm10,pm2_5',
        'timezone': 'auto',
      },
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException(
        'Empty air-quality response from Open-Meteo.',
      );
    }
    return OpenMeteoAirQualityDto.fromJson(data);
  }
}
