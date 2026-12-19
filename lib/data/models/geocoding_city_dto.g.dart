// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geocoding_city_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeocodingSearchResponseDto _$GeocodingSearchResponseDtoFromJson(
  Map<String, dynamic> json,
) => GeocodingSearchResponseDto(
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => GeocodingCityDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GeocodingCityDto>[],
);

GeocodingCityDto _$GeocodingCityDtoFromJson(Map<String, dynamic> json) =>
    GeocodingCityDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      country: json['country'] as String?,
      admin1: json['admin1'] as String?,
      timezone: json['timezone'] as String?,
    );
