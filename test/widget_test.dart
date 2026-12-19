import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/app.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/domain/entities/air_quality.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/entities/current_weather.dart';
import 'package:viom/domain/entities/daily_forecast.dart';
import 'package:viom/domain/entities/hourly_forecast.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/features/settings/cubit/settings_cubit.dart';
import 'package:viom/features/settings/cubit/settings_state.dart';
import 'package:viom/features/weather/bloc/weather_bloc.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';
import 'package:viom/features/weather/bloc/weather_state.dart';

class MockWeatherBloc extends MockBloc<WeatherEvent, WeatherState>
    implements WeatherBloc {}

class MockSettingsCubit extends MockCubit<SettingsState>
    implements SettingsCubit {}

void main() {
  late MockWeatherBloc weatherBloc;
  late MockSettingsCubit settingsCubit;

  final now = DateTime.now();
  const jaipur = CityLocation(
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
      observedAt: now,
      uvIndex: 5,
    ),
    hourly: <HourlyForecast>[
      HourlyForecast(
        time: now,
        temperatureC: 22,
        apparentTemperatureC: 21,
        precipitationProbability: 0,
        weatherCode: 1,
        conditionLabel: 'Mainly Clear',
        condition: WeatherCondition.partlyCloudy,
        iconKey: 'partly_cloudy_day',
        isDay: true,
        windSpeedKmh: 14,
      ),
    ],
    daily: <DailyForecast>[
      DailyForecast(
        date: now,
        maxTemperatureC: 26,
        minTemperatureC: 11,
        precipitationProbabilityMax: 0,
        weatherCode: 0,
        conditionLabel: 'Clear Sky',
        condition: WeatherCondition.clear,
        iconKey: 'clear_day',
        sunrise: DateTime(now.year, now.month, now.day, 6, 58),
        sunset: DateTime(now.year, now.month, now.day, 17, 42),
        uvIndexMax: 5,
        windSpeedMaxKmh: 18,
      ),
    ],
    airQuality: const AirQuality(
      usAqi: 28,
      europeanAqi: 20,
      pm25: 9.2,
      pm10: 16.4,
      category: 'Good',
    ),
    fetchedAt: now.toUtc(),
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(Brightness.light);
  });

  setUp(() {
    weatherBloc = MockWeatherBloc();
    settingsCubit = MockSettingsCubit();
    when(() => settingsCubit.state).thenReturn(
      const SettingsState(isLoaded: true),
    );
    when(() => settingsCubit.toggleThemeMode(
          platformBrightness: any(named: 'platformBrightness'),
        )).thenAnswer((_) async {});
  });

  testWidgets('ViomApp renders live Home weather dashboard without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    when(() => weatherBloc.state).thenReturn(
      WeatherState(
        status: WeatherStatus.success,
        city: jaipur,
        forecast: sampleForecast,
      ),
    );

    await tester.pumpWidget(
      ViomApp(weatherBloc: weatherBloc, settingsCubit: settingsCubit),
    );
    await tester.pumpAndSettle();

    expect(find.text('Jaipur, India'), findsOneWidget);
    expect(find.text('22°C'), findsOneWidget);
    expect(find.text('Mainly Clear'), findsOneWidget);
    expect(find.text('AQI 28'), findsOneWidget);
    expect(find.text('Hourly forecast'), findsOneWidget);
    expect(find.text('Conditions'), findsOneWidget);
    expect(find.text('7-day preview'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ViomApp renders offline banner when isFromCache is true', (
    tester,
  ) async {
    when(() => weatherBloc.state).thenReturn(
      WeatherState(
        status: WeatherStatus.success,
        city: jaipur,
        forecast: sampleForecast.copyWith(isFromCache: true),
        isFromCache: true,
      ),
    );

    await tester.pumpWidget(
      ViomApp(weatherBloc: weatherBloc, settingsCubit: settingsCubit),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Offline ·'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('ViomApp renders error view on cold-start failure', (
    tester,
  ) async {
    when(() => weatherBloc.state).thenReturn(
      const WeatherState(
        status: WeatherStatus.failure,
        failure: PermissionDeniedFailure(isPermanent: true),
      ),
    );

    await tester.pumpWidget(
      ViomApp(weatherBloc: weatherBloc, settingsCubit: settingsCubit),
    );
    await tester.pumpAndSettle();

    expect(find.text('Location unavailable'), findsOneWidget);
    expect(find.text('Open settings'), findsOneWidget);
    expect(find.text('Load Jaipur, India instead'), findsOneWidget);
  });
}
