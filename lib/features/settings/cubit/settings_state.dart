import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/domain/entities/weather_settings.dart';

part 'settings_state.freezed.dart';

/// Immutable state for the settings cubit.
@freezed
abstract class SettingsState with _$SettingsState {
  /// Creates a [SettingsState].
  const factory SettingsState({
    /// Active user preferences.
    @Default(WeatherSettings()) WeatherSettings settings,

    /// Whether initial preferences have finished loading from storage.
    @Default(false) bool isLoaded,

    /// Optional persistence failure.
    AppFailure? failure,
  }) = _SettingsState;
}
