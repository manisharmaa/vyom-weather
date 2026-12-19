// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_forecast.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HourlyForecast _$HourlyForecastFromJson(Map<String, dynamic> json) =>
    _HourlyForecast(
      time: DateTime.parse(json['time'] as String),
      temperatureC: (json['temperatureC'] as num).toDouble(),
      apparentTemperatureC: (json['apparentTemperatureC'] as num).toDouble(),
      precipitationProbability: (json['precipitationProbability'] as num)
          .toInt(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      conditionLabel: json['conditionLabel'] as String,
      condition: $enumDecode(_$WeatherConditionEnumMap, json['condition']),
      iconKey: json['iconKey'] as String,
      isDay: json['isDay'] as bool,
      windSpeedKmh: (json['windSpeedKmh'] as num).toDouble(),
    );

Map<String, dynamic> _$HourlyForecastToJson(_HourlyForecast instance) =>
    <String, dynamic>{
      'time': instance.time.toIso8601String(),
      'temperatureC': instance.temperatureC,
      'apparentTemperatureC': instance.apparentTemperatureC,
      'precipitationProbability': instance.precipitationProbability,
      'weatherCode': instance.weatherCode,
      'conditionLabel': instance.conditionLabel,
      'condition': _$WeatherConditionEnumMap[instance.condition]!,
      'iconKey': instance.iconKey,
      'isDay': instance.isDay,
      'windSpeedKmh': instance.windSpeedKmh,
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
