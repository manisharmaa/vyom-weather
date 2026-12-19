import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_location.freezed.dart';
part 'city_location.g.dart';

/// Represents a geographic city or saved weather location.
@freezed
abstract class CityLocation with _$CityLocation {
  /// Creates a [CityLocation].
  const factory CityLocation({
    /// Stable identifier (e.g. Open-Meteo ID or `gps_lat_lon`).
    required String id,

    /// Display name of the city or locality.
    required String name,

    /// Latitude in decimal degrees.
    required double latitude,

    /// Longitude in decimal degrees.
    required double longitude,

    /// Optional country name.
    String? country,

    /// Optional state, province, or administrative region.
    String? adminRegion,

    /// Optional IANA timezone identifier (e.g. `Asia/Kolkata`).
    String? timezone,

    /// Whether this location represents the user's current GPS position.
    @Default(false) bool isCurrentLocation,
  }) = _CityLocation;

  /// Creates a [CityLocation] from a JSON map.
  factory CityLocation.fromJson(Map<String, dynamic> json) =>
      _$CityLocationFromJson(json);
}
