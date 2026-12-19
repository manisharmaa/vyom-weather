// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_forecast.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeatherForecast _$WeatherForecastFromJson(Map<String, dynamic> json) =>
    _WeatherForecast(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timezone: json['timezone'] as String,
      utcOffsetSeconds: (json['utcOffsetSeconds'] as num).toInt(),
      current: CurrentWeather.fromJson(json['current'] as Map<String, dynamic>),
      hourly: (json['hourly'] as List<dynamic>)
          .map((e) => HourlyForecast.fromJson(e as Map<String, dynamic>))
          .toList(),
      daily: (json['daily'] as List<dynamic>)
          .map((e) => DailyForecast.fromJson(e as Map<String, dynamic>))
          .toList(),
      fetchedAt: DateTime.parse(json['fetchedAt'] as String),
      airQuality: json['airQuality'] == null
          ? null
          : AirQuality.fromJson(json['airQuality'] as Map<String, dynamic>),
      isFromCache: json['isFromCache'] as bool? ?? false,
    );

Map<String, dynamic> _$WeatherForecastToJson(_WeatherForecast instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timezone': instance.timezone,
      'utcOffsetSeconds': instance.utcOffsetSeconds,
      'current': instance.current,
      'hourly': instance.hourly,
      'daily': instance.daily,
      'fetchedAt': instance.fetchedAt.toIso8601String(),
      'airQuality': instance.airQuality,
      'isFromCache': instance.isFromCache,
    };
