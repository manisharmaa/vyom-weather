// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CurrentWeather _$CurrentWeatherFromJson(Map<String, dynamic> json) =>
    _CurrentWeather(
      temperatureC: (json['temperatureC'] as num).toDouble(),
      apparentTemperatureC: (json['apparentTemperatureC'] as num).toDouble(),
      humidityPercent: (json['humidityPercent'] as num).toInt(),
      windSpeedKmh: (json['windSpeedKmh'] as num).toDouble(),
      windDirectionDegrees: (json['windDirectionDegrees'] as num).toInt(),
      pressureHpa: (json['pressureHpa'] as num).toDouble(),
      cloudCoverPercent: (json['cloudCoverPercent'] as num).toInt(),
      precipitationMm: (json['precipitationMm'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      conditionLabel: json['conditionLabel'] as String,
      condition: $enumDecode(_$WeatherConditionEnumMap, json['condition']),
      iconKey: json['iconKey'] as String,
      isDay: json['isDay'] as bool,
      observedAt: DateTime.parse(json['observedAt'] as String),
      uvIndex: (json['uvIndex'] as num?)?.toDouble(),
      visibilityMeters: (json['visibilityMeters'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CurrentWeatherToJson(_CurrentWeather instance) =>
    <String, dynamic>{
      'temperatureC': instance.temperatureC,
      'apparentTemperatureC': instance.apparentTemperatureC,
      'humidityPercent': instance.humidityPercent,
      'windSpeedKmh': instance.windSpeedKmh,
      'windDirectionDegrees': instance.windDirectionDegrees,
      'pressureHpa': instance.pressureHpa,
      'cloudCoverPercent': instance.cloudCoverPercent,
      'precipitationMm': instance.precipitationMm,
      'weatherCode': instance.weatherCode,
      'conditionLabel': instance.conditionLabel,
      'condition': _$WeatherConditionEnumMap[instance.condition]!,
      'iconKey': instance.iconKey,
      'isDay': instance.isDay,
      'observedAt': instance.observedAt.toIso8601String(),
      'uvIndex': instance.uvIndex,
      'visibilityMeters': instance.visibilityMeters,
    };

const _$WeatherConditionEnumMap = {
  WeatherCondition.clear: 'clear',
  WeatherCondition.partlyCloudy: 'partlyCloudy',
  WeatherCondition.overcast: 'overcast',
  WeatherCondition.fog: 'fog',
  WeatherCondition.drizzle: 'drizzle',
  WeatherCondition.rain: 'rain',
  WeatherCondition.snow: 'snow',
  WeatherCondition.thunderstorm: 'thunderstorm',
  WeatherCondition.unknown: 'unknown',
};
