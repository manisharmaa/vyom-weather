// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_forecast_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenMeteoForecastDto _$OpenMeteoForecastDtoFromJson(
  Map<String, dynamic> json,
) => OpenMeteoForecastDto(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  timezone: json['timezone'] as String,
  utcOffsetSeconds: (json['utc_offset_seconds'] as num).toInt(),
  current: OpenMeteoCurrentDto.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
  hourly: OpenMeteoHourlyDto.fromJson(json['hourly'] as Map<String, dynamic>),
  daily: OpenMeteoDailyDto.fromJson(json['daily'] as Map<String, dynamic>),
);

OpenMeteoCurrentDto _$OpenMeteoCurrentDtoFromJson(Map<String, dynamic> json) =>
    OpenMeteoCurrentDto(
      time: json['time'] as String,
      temperature2m: (json['temperature_2m'] as num).toDouble(),
      relativeHumidity2m: (json['relative_humidity_2m'] as num).toInt(),
      apparentTemperature: (json['apparent_temperature'] as num).toDouble(),
      isDay: (json['is_day'] as num).toInt(),
      precipitation: (json['precipitation'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toInt(),
      cloudCover: (json['cloud_cover'] as num).toInt(),
      surfacePressure: (json['surface_pressure'] as num).toDouble(),
      windSpeed10m: (json['wind_speed_10m'] as num).toDouble(),
      windDirection10m: (json['wind_direction_10m'] as num).toInt(),
    );

OpenMeteoHourlyDto _$OpenMeteoHourlyDtoFromJson(Map<String, dynamic> json) =>
    OpenMeteoHourlyDto(
      time: (json['time'] as List<dynamic>).map((e) => e as String).toList(),
      temperature2m: (json['temperature_2m'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      apparentTemperature: (json['apparent_temperature'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      precipitationProbability:
          (json['precipitation_probability'] as List<dynamic>)
              .map((e) => (e as num?)?.toInt())
              .toList(),
      weatherCode: (json['weather_code'] as List<dynamic>)
          .map((e) => (e as num?)?.toInt())
          .toList(),
      windSpeed10m: (json['wind_speed_10m'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      isDay: (json['is_day'] as List<dynamic>)
          .map((e) => (e as num?)?.toInt())
          .toList(),
    );

OpenMeteoDailyDto _$OpenMeteoDailyDtoFromJson(
  Map<String, dynamic> json,
) => OpenMeteoDailyDto(
  time: (json['time'] as List<dynamic>).map((e) => e as String).toList(),
  weatherCode: (json['weather_code'] as List<dynamic>)
      .map((e) => (e as num?)?.toInt())
      .toList(),
  temperature2mMax: (json['temperature_2m_max'] as List<dynamic>)
      .map((e) => (e as num?)?.toDouble())
      .toList(),
  temperature2mMin: (json['temperature_2m_min'] as List<dynamic>)
      .map((e) => (e as num?)?.toDouble())
      .toList(),
  sunrise: (json['sunrise'] as List<dynamic>).map((e) => e as String?).toList(),
  sunset: (json['sunset'] as List<dynamic>).map((e) => e as String?).toList(),
  uvIndexMax: (json['uv_index_max'] as List<dynamic>)
      .map((e) => (e as num?)?.toDouble())
      .toList(),
  precipitationProbabilityMax:
      (json['precipitation_probability_max'] as List<dynamic>)
          .map((e) => (e as num?)?.toInt())
          .toList(),
  windSpeed10mMax: (json['wind_speed_10m_max'] as List<dynamic>)
      .map((e) => (e as num?)?.toDouble())
      .toList(),
);
