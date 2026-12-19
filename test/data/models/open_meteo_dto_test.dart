import 'package:flutter_test/flutter_test.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/data/models/geocoding_city_dto.dart';
import 'package:viom/data/models/open_meteo_air_quality_dto.dart';
import 'package:viom/data/models/open_meteo_forecast_dto.dart';

void main() {
  group('Open-Meteo DTOs', () {
    test('OpenMeteoForecastDto parses and maps to WeatherForecast', () {
      final json = <String, dynamic>{
        'latitude': 28.625,
        'longitude': 77.25,
        'utc_offset_seconds': 19800,
        'timezone': 'Asia/Kolkata',
        'current': <String, dynamic>{
          'time': '2026-12-19T17:15',
          'temperature_2m': 22.4,
          'relative_humidity_2m': 45,
          'apparent_temperature': 21.8,
          'is_day': 1,
          'precipitation': 0.0,
          'weather_code': 2,
          'cloud_cover': 25,
          'surface_pressure': 1015.2,
          'wind_speed_10m': 8.5,
          'wind_direction_10m': 290,
        },
        'hourly': <String, dynamic>{
          'time': <String>['2026-12-19T17:00', '2026-12-19T18:00'],
          'temperature_2m': <double?>[22.4, 20.1],
          'apparent_temperature': <double?>[21.8, 19.5],
          'precipitation_probability': <int?>[null, 10],
          'weather_code': <int?>[2, 0],
          'wind_speed_10m': <double?>[8.5, 6.2],
          'is_day': <int?>[1, 0],
        },
        'daily': <String, dynamic>{
          'time': <String>['2026-12-19'],
          'weather_code': <int?>[2],
          'temperature_2m_max': <double?>[24.5],
          'temperature_2m_min': <double?>[11.2],
          'sunrise': <String?>['2026-12-19T07:08'],
          'sunset': <String?>['2026-12-19T17:28'],
          'uv_index_max': <double?>[4.5],
          'precipitation_probability_max': <int?>[5],
          'wind_speed_10m_max': <double?>[12.3],
        },
      };

      final dto = OpenMeteoForecastDto.fromJson(json);
      final fetchedAt = DateTime.utc(2026, 12, 19, 11, 45);
      final forecast = dto.toDomain(fetchedAt: fetchedAt);

      expect(forecast.timezone, 'Asia/Kolkata');
      expect(forecast.current.temperatureC, 22.4);
      expect(forecast.current.condition, WeatherCondition.partlyCloudy);
      expect(forecast.current.conditionLabel, 'Partly Cloudy');
      expect(forecast.current.uvIndex, 4.5);

      expect(forecast.hourly.length, 2);
      expect(forecast.hourly.first.precipitationProbability, 0);
      expect(forecast.hourly[1].isDay, isFalse);
      expect(forecast.hourly[1].iconKey, 'clear_night');

      expect(forecast.daily.length, 1);
      expect(forecast.daily.first.maxTemperatureC, 24.5);
      expect(forecast.fetchedAt, fetchedAt);
    });

    test('OpenMeteoAirQualityDto parses and computes category', () {
      final dto = OpenMeteoAirQualityDto.fromJson(const <String, dynamic>{
        'current': <String, dynamic>{
          'us_aqi': 72,
          'european_aqi': 40,
          'pm10': 31.2,
          'pm2_5': 22.1,
        },
      });

      final aqi = dto.toDomain();
      expect(aqi, isNotNull);
      expect(aqi!.usAqi, 72);
      expect(aqi.category, 'Moderate');
      expect(aqi.pm25, 22.1);
    });

    test('GeocodingSearchResponseDto handles empty results safely', () {
      final dto = GeocodingSearchResponseDto.fromJson(
        const <String, dynamic>{'generationtime_ms': 0.4},
      );
      expect(dto.results, isEmpty);
    });

    test('GeocodingCityDto maps to CityLocation', () {
      final dto = GeocodingCityDto.fromJson(const <String, dynamic>{
        'id': 1273294,
        'name': 'New Delhi',
        'latitude': 28.63576,
        'longitude': 77.22445,
        'country': 'India',
        'admin1': 'Delhi',
        'timezone': 'Asia/Kolkata',
      });

      final city = dto.toDomain();
      expect(city.id, '1273294');
      expect(city.name, 'New Delhi');
      expect(city.adminRegion, 'Delhi');
      expect(city.isCurrentLocation, isFalse);
    });
  });
}
