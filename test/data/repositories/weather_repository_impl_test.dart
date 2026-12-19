import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/data/models/open_meteo_air_quality_dto.dart';
import 'package:viom/data/models/open_meteo_forecast_dto.dart';
import 'package:viom/data/repositories/weather_repository_impl.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/data/services/weather_remote_service.dart';
import 'package:viom/domain/entities/current_weather.dart';
import 'package:viom/domain/entities/weather_forecast.dart';

class MockWeatherRemoteService extends Mock implements WeatherRemoteService {}

class MockLocalStorageService extends Mock implements LocalStorageService {}

void main() {
  late MockWeatherRemoteService remoteService;
  late MockLocalStorageService localStorage;
  late WeatherRepositoryImpl repository;
  final now = DateTime.utc(2026, 12, 19, 12);

  setUpAll(() {
    registerFallbackValue(_sampleForecast(now));
  });

  setUp(() {
    remoteService = MockWeatherRemoteService();
    localStorage = MockLocalStorageService();
    repository = WeatherRepositoryImpl(
      remoteService: remoteService,
      localStorage: localStorage,
      clock: () => now,
    );
  });

  group('WeatherRepositoryImpl', () {
    test('fetches forecast and air quality concurrently and caches result', () async {
      when(() => localStorage.getCachedWeather(any())).thenReturn(null);
      when(
        () => remoteService.fetchForecast(latitude: 28.61, longitude: 77.21),
      ).thenAnswer((_) async => _sampleForecastDto());
      when(
        () => remoteService.fetchAirQuality(latitude: 28.61, longitude: 77.21),
      ).thenAnswer(
        (_) async => const OpenMeteoAirQualityDto(
          current: OpenMeteoAirQualityCurrentDto(
            usAqi: 42,
            europeanAqi: 20,
            pm25: 10.5,
            pm10: 18,
          ),
        ),
      );
      when(
        () => localStorage.saveCachedWeather(any(), any()),
      ).thenAnswer((_) async => true);

      final result = await repository.getWeather(
        latitude: 28.61,
        longitude: 77.21,
      );

      expect(result, isA<Success<WeatherForecast>>());
      final forecast = result.dataOrNull!;
      expect(forecast.isFromCache, isFalse);
      expect(forecast.airQuality?.usAqi, 42);
      expect(forecast.airQuality?.category, 'Good');
      verify(() => localStorage.saveCachedWeather('28.61_77.21', any())).called(1);
    });

    test('degrades gracefully when air quality endpoint fails', () async {
      when(() => localStorage.getCachedWeather(any())).thenReturn(null);
      when(
        () => remoteService.fetchForecast(latitude: 28.61, longitude: 77.21),
      ).thenAnswer((_) async => _sampleForecastDto());
      when(
        () => remoteService.fetchAirQuality(latitude: 28.61, longitude: 77.21),
      ).thenThrow(Exception('AQI down'));
      when(
        () => localStorage.saveCachedWeather(any(), any()),
      ).thenAnswer((_) async => true);

      final result = await repository.getWeather(
        latitude: 28.61,
        longitude: 77.21,
      );

      expect(result, isA<Success<WeatherForecast>>());
      expect(result.dataOrNull!.airQuality, isNull);
    });

    test('falls back to stale cache marked isFromCache when network fails', () async {
      final stale = _sampleForecast(now.subtract(const Duration(hours: 2)));
      when(() => localStorage.getCachedWeather('28.61_77.21')).thenReturn(stale);
      when(
        () => remoteService.fetchForecast(latitude: 28.61, longitude: 77.21),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionError,
        ),
      );
      when(
        () => remoteService.fetchAirQuality(latitude: 28.61, longitude: 77.21),
      ).thenThrow(Exception('Offline'));

      final result = await repository.getWeather(
        latitude: 28.61,
        longitude: 77.21,
      );

      expect(result, isA<Success<WeatherForecast>>());
      expect(result.dataOrNull!.isFromCache, isTrue);
    });

    test('returns FailureResult when network fails and no cache exists', () async {
      when(() => localStorage.getCachedWeather(any())).thenReturn(null);
      when(
        () => remoteService.fetchForecast(latitude: 28.61, longitude: 77.21),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionTimeout,
        ),
      );
      when(
        () => remoteService.fetchAirQuality(latitude: 28.61, longitude: 77.21),
      ).thenThrow(Exception('Offline'));

      final result = await repository.getWeather(
        latitude: 28.61,
        longitude: 77.21,
      );

      expect(result, isA<FailureResult<WeatherForecast>>());
      expect(result.failureOrNull, isA<TimeoutFailure>());
    });
  });
}

OpenMeteoForecastDto _sampleForecastDto() => const OpenMeteoForecastDto(
  latitude: 28.61,
  longitude: 77.21,
  timezone: 'Asia/Kolkata',
  utcOffsetSeconds: 19800,
  current: OpenMeteoCurrentDto(
    time: '2026-12-19T12:00',
    temperature2m: 23,
    relativeHumidity2m: 40,
    apparentTemperature: 22.5,
    isDay: 1,
    precipitation: 0,
    weatherCode: 0,
    cloudCover: 10,
    surfacePressure: 1016,
    windSpeed10m: 7.5,
    windDirection10m: 270,
  ),
  hourly: OpenMeteoHourlyDto(
    time: <String>['2026-12-19T12:00'],
    temperature2m: <double?>[23],
    apparentTemperature: <double?>[22.5],
    precipitationProbability: <int?>[0],
    weatherCode: <int?>[0],
    windSpeed10m: <double?>[7.5],
    isDay: <int?>[1],
  ),
  daily: OpenMeteoDailyDto(
    time: <String>['2026-12-19'],
    weatherCode: <int?>[0],
    temperature2mMax: <double?>[25],
    temperature2mMin: <double?>[12],
    sunrise: <String?>['2026-12-19T07:08'],
    sunset: <String?>['2026-12-19T17:28'],
    uvIndexMax: <double?>[5],
    precipitationProbabilityMax: <int?>[0],
    windSpeed10mMax: <double?>[11],
  ),
);

WeatherForecast _sampleForecast(DateTime fetchedAt) => WeatherForecast(
  latitude: 28.61,
  longitude: 77.21,
  timezone: 'Asia/Kolkata',
  utcOffsetSeconds: 19800,
  current: CurrentWeather(
    temperatureC: 23,
    apparentTemperatureC: 22.5,
    humidityPercent: 40,
    windSpeedKmh: 7.5,
    windDirectionDegrees: 270,
    pressureHpa: 1016,
    cloudCoverPercent: 10,
    precipitationMm: 0,
    weatherCode: 0,
    conditionLabel: 'Clear Sky',
    condition: WeatherCondition.clear,
    iconKey: 'clear_day',
    isDay: true,
    observedAt: fetchedAt,
  ),
  hourly: const [],
  daily: const [],
  fetchedAt: fetchedAt,
);
