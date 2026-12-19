// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'air_quality.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AirQuality _$AirQualityFromJson(Map<String, dynamic> json) => _AirQuality(
  usAqi: (json['usAqi'] as num).toInt(),
  europeanAqi: (json['europeanAqi'] as num).toInt(),
  pm25: (json['pm25'] as num).toDouble(),
  pm10: (json['pm10'] as num).toDouble(),
  category: json['category'] as String,
);

Map<String, dynamic> _$AirQualityToJson(_AirQuality instance) =>
    <String, dynamic>{
      'usAqi': instance.usAqi,
      'europeanAqi': instance.europeanAqi,
      'pm25': instance.pm25,
      'pm10': instance.pm10,
      'category': instance.category,
    };
