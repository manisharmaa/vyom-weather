import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/entities/weather_forecast.dart';

part 'weather_state.freezed.dart';

/// Lifecycle status for [WeatherState].
enum WeatherStatus {
  /// Initial state before startup load begins.
  initial,

  /// Cold-start loading with no forecast on screen yet.
  loading,

  /// Background/pull-to-refresh while keeping existing forecast visible.
  refreshing,

  /// Forecast loaded (either live or cached fallback).
  success,

  /// Operation failed; check [WeatherState.forecast] to see if stale data exists.
  failure,
}

/// Immutable state emitted by the weather BLoC.
@freezed
abstract class WeatherState with _$WeatherState {
  /// Creates a [WeatherState].
  const factory WeatherState({
    /// Current loading/display status.
    @Default(WeatherStatus.initial) WeatherStatus status,

    /// Currently active location.
    CityLocation? city,

    /// Latest loaded weather forecast.
    WeatherForecast? forecast,

    /// Whether [forecast] was served from offline cache after a network error.
    @Default(false) bool isFromCache,

    /// Typed failure for error views or snackbars.
    AppFailure? failure,
  }) = _WeatherState;
}
