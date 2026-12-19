import 'package:json_annotation/json_annotation.dart';
import 'package:viom/domain/entities/city_location.dart';

part 'geocoding_city_dto.g.dart';

/// Wrapper DTO for the Open-Meteo `/v1/search` geocoding response.
@JsonSerializable(createToJson: false)
class GeocodingSearchResponseDto {
  /// Creates a [GeocodingSearchResponseDto].
  const GeocodingSearchResponseDto({this.results = const <GeocodingCityDto>[]});

  /// Parses a [GeocodingSearchResponseDto] from JSON.
  factory GeocodingSearchResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GeocodingSearchResponseDtoFromJson(json);

  /// Matching city results (empty when no matches are found).
  final List<GeocodingCityDto> results;
}

/// DTO for a single city result from Open-Meteo Geocoding.
@JsonSerializable(createToJson: false)
class GeocodingCityDto {
  /// Creates a [GeocodingCityDto].
  const GeocodingCityDto({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.country,
    this.admin1,
    this.timezone,
  });

  /// Parses a [GeocodingCityDto] from JSON.
  factory GeocodingCityDto.fromJson(Map<String, dynamic> json) =>
      _$GeocodingCityDtoFromJson(json);

  /// Open-Meteo numeric location ID.
  final int id;

  /// City name.
  final String name;

  /// Latitude in decimal degrees.
  final double latitude;

  /// Longitude in decimal degrees.
  final double longitude;

  /// Country name.
  final String? country;

  /// First-level administrative region (state/province).
  final String? admin1;

  /// IANA timezone name.
  final String? timezone;

  /// Converts this DTO into a domain [CityLocation].
  CityLocation toDomain() => CityLocation(
    id: id.toString(),
    name: name,
    latitude: latitude,
    longitude: longitude,
    country: country,
    adminRegion: admin1,
    timezone: timezone,
  );
}
