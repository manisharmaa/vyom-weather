// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_air_quality_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenMeteoAirQualityDto _$OpenMeteoAirQualityDtoFromJson(
  Map<String, dynamic> json,
) => OpenMeteoAirQualityDto(
  current: json['current'] == null
      ? null
      : OpenMeteoAirQualityCurrentDto.fromJson(
          json['current'] as Map<String, dynamic>,
        ),
);

OpenMeteoAirQualityCurrentDto _$OpenMeteoAirQualityCurrentDtoFromJson(
  Map<String, dynamic> json,
) => OpenMeteoAirQualityCurrentDto(
  usAqi: (json['us_aqi'] as num?)?.toInt(),
  europeanAqi: (json['european_aqi'] as num?)?.toInt(),
  pm25: (json['pm2_5'] as num?)?.toDouble(),
  pm10: (json['pm10'] as num?)?.toDouble(),
);
