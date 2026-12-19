import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viom/domain/entities/weather_settings.dart';
import 'package:viom/domain/repositories/settings_repository.dart';
import 'package:viom/features/settings/cubit/settings_state.dart';

/// Manages persisted user preferences for units and app theme mode.
class SettingsCubit extends Cubit<SettingsState> {
  /// Creates a [SettingsCubit].
  SettingsCubit({required SettingsRepository settingsRepository})
    : _settingsRepository = settingsRepository,
      super(const SettingsState());

  final SettingsRepository _settingsRepository;

  /// Loads persisted settings from local storage.
  Future<void> loadSettings() async {
    final result = await _settingsRepository.loadSettings();
    result.when(
      success: (settings) => emit(
        state.copyWith(settings: settings, isLoaded: true, failure: null),
      ),
      failure: (failure) => emit(
        state.copyWith(isLoaded: true, failure: failure),
      ),
    );
  }

  /// Toggles between light and dark theme modes, resolving `system` against
  /// [platformBrightness].
  Future<void> toggleThemeMode({
    Brightness platformBrightness = Brightness.light,
  }) async {
    final currentlyDark = switch (state.settings.themeMode) {
      AppThemeMode.dark => true,
      AppThemeMode.light => false,
      AppThemeMode.system => platformBrightness == Brightness.dark,
    };
    final nextMode = currentlyDark ? AppThemeMode.light : AppThemeMode.dark;
    await setThemeMode(nextMode);
  }

  /// Updates the preferred [TemperatureUnit].
  Future<void> setTemperatureUnit(TemperatureUnit unit) =>
      _updateSettings(state.settings.copyWith(temperatureUnit: unit));

  /// Updates the preferred [WindSpeedUnit].
  Future<void> setWindSpeedUnit(WindSpeedUnit unit) =>
      _updateSettings(state.settings.copyWith(windSpeedUnit: unit));

  /// Updates the preferred [PressureUnit].
  Future<void> setPressureUnit(PressureUnit unit) =>
      _updateSettings(state.settings.copyWith(pressureUnit: unit));

  /// Updates the preferred [AppThemeMode].
  Future<void> setThemeMode(AppThemeMode mode) =>
      _updateSettings(state.settings.copyWith(themeMode: mode));

  Future<void> _updateSettings(WeatherSettings updated) async {
    emit(state.copyWith(settings: updated, failure: null));
    final result = await _settingsRepository.saveSettings(updated);
    result.when(
      success: (_) {},
      failure: (failure) => emit(state.copyWith(failure: failure)),
    );
  }
}
