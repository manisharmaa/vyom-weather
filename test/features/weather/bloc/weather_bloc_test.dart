import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/entities/current_weather.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/domain/repositories/weather_repository.dart';
import 'package:viom/features/weather/bloc/weather_bloc.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';
import 'package:viom/features/weather/bloc/weather_state.dart';

class MockWeatherRepository extends Mock implements WeatherRepository {}

class MockLocationRepository extends Mock implements LocationRepository {}

void main() {
  late MockWeatherRepository weatherRepository;
  late MockLocationRepository locationRepository;

  const sampleCity = CityLocation(
    id: '1269515',
    name: 'Jaipur',
    latitude: 26.9124,
    longitude: 75.7873,
    country: 'India',
  );

  final sampleForecast = WeatherForecast(
    latitude: 26.9124,
    longitude: 75.7873,
    timezone: 'Asia/Kolkata',
    utcOffsetSeconds: 19800,
    current: CurrentWeather(
      temperatureC: 22,
      apparentTemperatureC: 21,
      humidityPercent: 42,
      windSpeedKmh: 14,
      windDirectionDegrees: 315,
      pressureHpa: 1016,
      cloudCoverPercent: 15,
      precipitationMm: 0,
      weatherCode: 1,
      conditionLabel: 'Mainly Clear',
      condition: WeatherCondition.partlyCloudy,
      iconKey: 'partly_cloudy_day',
      isDay: true,
      observedAt: DateTime.utc(2026, 12, 19, 12),
    ),
    hourly: const [],
    daily: const [],
    fetchedAt: DateTime.utc(2026, 12, 19, 12),
  );

  setUpAll(() {
    registerFallbackValue(sampleCity);
  });

  setUp(() {
    weatherRepository = MockWeatherRepository();
    locationRepository = MockLocationRepository();
    when(() => locationRepository.setActiveLocation(any())).thenAnswer(
      (_) async => const Success<void>(null),
    );
  });

  group('WeatherBloc', () {
    blocTest<WeatherBloc, WeatherState>(
      'WeatherStarted loads active city weather when saved',
      build: () {
        when(() => locationRepository.getActiveLocation()).thenAnswer(
          (_) async => sampleCity,
        );
        when(
          () => weatherRepository.getWeather(
            latitude: sampleCity.latitude,
            longitude: sampleCity.longitude,
          ),
        ).thenAnswer((_) async => Success<WeatherForecast>(sampleForecast));
        return WeatherBloc(
          weatherRepository: weatherRepository,
          locationRepository: locationRepository,
        );
      },
      act: (bloc) => bloc.add(const WeatherStarted()),
      expect: () => <WeatherState>[
        const WeatherState(status: WeatherStatus.loading),
        WeatherState(
          status: WeatherStatus.success,
          city: sampleCity,
          forecast: sampleForecast,
        ),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'WeatherStarted falls back to GPS when no active city is saved',
      build: () {
        when(() => locationRepository.getActiveLocation()).thenAnswer(
          (_) async => null,
        );
        when(() => locationRepository.getCurrentLocation()).thenAnswer(
          (_) async => const Success<CityLocation>(sampleCity),
        );
        when(
          () => weatherRepository.getWeather(
            latitude: sampleCity.latitude,
            longitude: sampleCity.longitude,
          ),
        ).thenAnswer((_) async => Success<WeatherForecast>(sampleForecast));
        return WeatherBloc(
          weatherRepository: weatherRepository,
          locationRepository: locationRepository,
        );
      },
      act: (bloc) => bloc.add(const WeatherStarted()),
      expect: () => <WeatherState>[
        const WeatherState(status: WeatherStatus.loading),
        WeatherState(
          status: WeatherStatus.success,
          city: sampleCity,
          forecast: sampleForecast,
        ),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'WeatherStarted emits failure when no active city and GPS is denied',
      build: () {
        when(() => locationRepository.getActiveLocation()).thenAnswer(
          (_) async => null,
        );
        when(() => locationRepository.getCurrentLocation()).thenAnswer(
          (_) async => const FailureResult<CityLocation>(
            PermissionDeniedFailure(),
          ),
        );
        return WeatherBloc(
          weatherRepository: weatherRepository,
          locationRepository: locationRepository,
        );
      },
      act: (bloc) => bloc.add(const WeatherStarted()),
      expect: () => const <WeatherState>[
        WeatherState(status: WeatherStatus.loading),
        WeatherState(
          status: WeatherStatus.failure,
          failure: PermissionDeniedFailure(),
        ),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'WeatherRefreshed preserves existing forecast on failure',
      seed: () => WeatherState(
        status: WeatherStatus.success,
        city: sampleCity,
        forecast: sampleForecast,
      ),
      build: () {
        when(
          () => weatherRepository.getWeather(
            latitude: sampleCity.latitude,
            longitude: sampleCity.longitude,
            forceRefresh: true,
          ),
        ).thenAnswer(
          (_) async => const FailureResult<WeatherForecast>(NetworkFailure()),
        );
        return WeatherBloc(
          weatherRepository: weatherRepository,
          locationRepository: locationRepository,
        );
      },
      act: (bloc) => bloc.add(const WeatherRefreshed()),
      expect: () => <WeatherState>[
        WeatherState(
          status: WeatherStatus.refreshing,
          city: sampleCity,
          forecast: sampleForecast,
        ),
        WeatherState(
          status: WeatherStatus.failure,
          city: sampleCity,
          forecast: sampleForecast,
          failure: const NetworkFailure(),
        ),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'WeatherStarted falls back to previously saved GPS city when GPS is turned off',
      build: () {
        final savedGps = sampleCity.copyWith(isCurrentLocation: true);
        when(() => locationRepository.getActiveLocation()).thenAnswer(
          (_) async => savedGps,
        );
        when(() => locationRepository.getCurrentLocation()).thenAnswer(
          (_) async => const FailureResult<CityLocation>(
            LocationServiceDisabledFailure(),
          ),
        );
        when(
          () => weatherRepository.getWeather(
            latitude: savedGps.latitude,
            longitude: savedGps.longitude,
          ),
        ).thenAnswer((_) async => Success<WeatherForecast>(sampleForecast));
        return WeatherBloc(
          weatherRepository: weatherRepository,
          locationRepository: locationRepository,
        );
      },
      act: (bloc) => bloc.add(const WeatherStarted()),
      expect: () => <WeatherState>[
        const WeatherState(status: WeatherStatus.loading),
        WeatherState(
          status: WeatherStatus.success,
          city: sampleCity.copyWith(isCurrentLocation: true),
          forecast: sampleForecast,
        ),
      ],
    );
  });
}
