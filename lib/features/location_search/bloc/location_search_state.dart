import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/domain/entities/city_location.dart';

part 'location_search_state.freezed.dart';

/// Lifecycle status for city search.
enum LocationSearchStatus {
  /// Initial / cleared state showing quick suggestions.
  initial,

  /// Remote geocoding request in flight.
  loading,

  /// Matching cities returned.
  success,

  /// Search completed with zero matching cities.
  empty,

  /// Search failed with an [AppFailure].
  failure,
}

/// Immutable state for location search.
@freezed
abstract class LocationSearchState with _$LocationSearchState {
  /// Creates a [LocationSearchState].
  const factory LocationSearchState({
    /// Current search status.
    @Default(LocationSearchStatus.initial) LocationSearchStatus status,

    /// Current query string.
    @Default('') String query,

    /// Matching cities returned by Open-Meteo Geocoding.
    @Default(<CityLocation>[]) List<CityLocation> results,

    /// Optional error details when [status] is [LocationSearchStatus.failure].
    AppFailure? failure,
  }) = _LocationSearchState;
}
