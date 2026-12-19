import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/domain/entities/weather_settings.dart';
import 'package:viom/domain/repositories/settings_repository.dart';
import 'package:viom/features/settings/cubit/settings_cubit.dart';
import 'package:viom/features/settings/cubit/settings_state.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository repository;

  setUpAll(() {
    registerFallbackValue(const WeatherSettings());
  });

  setUp(() {
    repository = MockSettingsRepository();
    when(() => repository.saveSettings(any())).thenAnswer(
      (_) async => const Success<void>(null),
    );
  });

  group('SettingsCubit', () {
    blocTest<SettingsCubit, SettingsState>(
      'loadSettings emits persisted settings and isLoaded=true',
      build: () {
        when(() => repository.loadSettings()).thenAnswer(
          (_) async => const Success<WeatherSettings>(
            WeatherSettings(
              temperatureUnit: TemperatureUnit.fahrenheit,
              themeMode: AppThemeMode.dark,
            ),
          ),
        );
        return SettingsCubit(settingsRepository: repository);
      },
      act: (cubit) => cubit.loadSettings(),
      expect: () => const <SettingsState>[
        SettingsState(
          settings: WeatherSettings(
            temperatureUnit: TemperatureUnit.fahrenheit,
            themeMode: AppThemeMode.dark,
          ),
          isLoaded: true,
        ),
      ],
    );

    blocTest<SettingsCubit, SettingsState>(
      'toggleThemeMode switches from light to dark and persists',
      build: () => SettingsCubit(settingsRepository: repository),
      act: (cubit) => cubit.toggleThemeMode(),
      expect: () => const <SettingsState>[
        SettingsState(
          settings: WeatherSettings(themeMode: AppThemeMode.dark),
        ),
      ],
      verify: (_) {
        verify(
          () => repository.saveSettings(
            const WeatherSettings(themeMode: AppThemeMode.dark),
          ),
        ).called(1);
      },
    );

    blocTest<SettingsCubit, SettingsState>(
      'setTemperatureUnit emits failure when persistence fails',
      build: () {
        when(() => repository.saveSettings(any())).thenAnswer(
          (_) async => const FailureResult<void>(CacheFailure()),
        );
        return SettingsCubit(settingsRepository: repository);
      },
      act: (cubit) => cubit.setTemperatureUnit(TemperatureUnit.fahrenheit),
      expect: () => const <SettingsState>[
        SettingsState(
          settings: WeatherSettings(
            temperatureUnit: TemperatureUnit.fahrenheit,
          ),
        ),
        SettingsState(
          settings: WeatherSettings(
            temperatureUnit: TemperatureUnit.fahrenheit,
          ),
          failure: CacheFailure(),
        ),
      ],
    );
  });
}
