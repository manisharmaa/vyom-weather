// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_forecast.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyForecast _$DailyForecastFromJson(Map<String, dynamic> json) =>
    _DailyForecast(
      date: DateTime.parse(json['date'] as String),
      maxTemperatureC: (json['maxTemperatureC'] as num).toDouble(),
      minTemperatureC: (json['minTemperatureC'] as num).toDouble(),
      precipitationProbabilityMax: (json['precipitationProbabilityMax'] as num)
          .toInt(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      conditionLabel: json['conditionLabel'] as String,
      condition: $enumDecode(_$WeatherConditionEnumMap, json['condition']),
      iconKey: json['iconKey'] as String,
      sunrise: DateTime.parse(json['sunrise'] as String),
      sunset: DateTime.parse(json['sunset'] as String),
      uvIndexMax: (json['uvIndexMax'] as num).toDouble(),
      windSpeedMaxKmh: (json['windSpeedMaxKmh'] as num).toDouble(),
    );

Map<String, dynamic> _$DailyForecastToJson(_DailyForecast instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'maxTemperatureC': instance.maxTemperatureC,
      'minTemperatureC': instance.minTemperatureC,
      'precipitationProbabilityMax': instance.precipitationProbabilityMax,
      'weatherCode': instance.weatherCode,
      'conditionLabel': instance.conditionLabel,
      'condition': _$WeatherConditionEnumMap[instance.condition]!,
      'iconKey': instance.iconKey,
      'sunrise': instance.sunrise.toIso8601String(),
      'sunset': instance.sunset.toIso8601String(),
      'uvIndexMax': instance.uvIndexMax,
      'windSpeedMaxKmh': instance.windSpeedMaxKmh,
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
