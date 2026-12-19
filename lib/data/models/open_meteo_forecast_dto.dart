import 'package:json_annotation/json_annotation.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/domain/entities/air_quality.dart';
import 'package:viom/domain/entities/current_weather.dart';
import 'package:viom/domain/entities/daily_forecast.dart';
import 'package:viom/domain/entities/hourly_forecast.dart';
import 'package:viom/domain/entities/weather_forecast.dart';

part 'open_meteo_forecast_dto.g.dart';

/// Root DTO for the Open-Meteo `/v1/forecast` JSON response.
@JsonSerializable(createToJson: false)
class OpenMeteoForecastDto {
  /// Creates an [OpenMeteoForecastDto].
  const OpenMeteoForecastDto({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.utcOffsetSeconds,
    required this.current,
    required this.hourly,
    required this.daily,
  });

  /// Parses an [OpenMeteoForecastDto] from JSON.
  factory OpenMeteoForecastDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoForecastDtoFromJson(json);

  /// Grid latitude.
  final double latitude;

  /// Grid longitude.
  final double longitude;

  /// IANA timezone name.
  final String timezone;

  /// UTC offset in seconds.
  @JsonKey(name: 'utc_offset_seconds')
  final int utcOffsetSeconds;

  /// Current weather block.
  final OpenMeteoCurrentDto current;

  /// Hourly series block.
  final OpenMeteoHourlyDto hourly;

  /// Daily series block.
  final OpenMeteoDailyDto daily;

  /// Maps this DTO + optional [airQuality] into a clean domain [WeatherForecast].
  WeatherForecast toDomain({
    required DateTime fetchedAt,
    AirQuality? airQuality,
  }) {
    final currentIsDay = current.isDay == 1;
    final currentWmo = WmoWeatherMapper.map(
      current.weatherCode,
      isDay: currentIsDay,
    );

    final domainCurrent = CurrentWeather(
      temperatureC: current.temperature2m,
      apparentTemperatureC: current.apparentTemperature,
      humidityPercent: current.relativeHumidity2m,
      windSpeedKmh: current.windSpeed10m,
      windDirectionDegrees: current.windDirection10m,
      pressureHpa: current.surfacePressure,
      cloudCoverPercent: current.cloudCover,
      precipitationMm: current.precipitation,
      weatherCode: current.weatherCode,
      conditionLabel: currentWmo.label,
      condition: currentWmo.condition,
      iconKey: currentWmo.iconKey,
      isDay: currentIsDay,
      observedAt: DateTime.parse(current.time),
      uvIndex: daily.uvIndexMax.isNotEmpty ? daily.uvIndexMax.first : null,
    );

    final hourlyCount = hourly.time.length;
    final domainHourly = <HourlyForecast>[];
    for (var i = 0; i < hourlyCount; i++) {
      final code = _atOr(hourly.weatherCode, i, 0) ?? 0;
      final isDay = (_atOr(hourly.isDay, i, 1) ?? 1) == 1;
      final wmo = WmoWeatherMapper.map(code, isDay: isDay);

      domainHourly.add(
        HourlyForecast(
          time: DateTime.parse(hourly.time[i]),
          temperatureC: _atOr(hourly.temperature2m, i, 0) ?? 0,
          apparentTemperatureC:
              _atOr(hourly.apparentTemperature, i, 0) ?? 0,
          precipitationProbability:
              _atOr(hourly.precipitationProbability, i, 0) ?? 0,
          weatherCode: code,
          conditionLabel: wmo.label,
          condition: wmo.condition,
          iconKey: wmo.iconKey,
          isDay: isDay,
          windSpeedKmh: _atOr(hourly.windSpeed10m, i, 0) ?? 0,
        ),
      );
    }

    final dailyCount = daily.time.length;
    final domainDaily = <DailyForecast>[];
    for (var i = 0; i < dailyCount; i++) {
      final code = _atOr(daily.weatherCode, i, 0) ?? 0;
      final wmo = WmoWeatherMapper.map(code);
      final date = DateTime.parse(daily.time[i]);

      domainDaily.add(
        DailyForecast(
          date: date,
          maxTemperatureC: _atOr(daily.temperature2mMax, i, 0) ?? 0,
          minTemperatureC: _atOr(daily.temperature2mMin, i, 0) ?? 0,
          precipitationProbabilityMax:
              _atOr(daily.precipitationProbabilityMax, i, 0) ?? 0,
          weatherCode: code,
          conditionLabel: wmo.label,
          condition: wmo.condition,
          iconKey: wmo.iconKey,
          sunrise: _parseDateOr(daily.sunrise, i, date),
          sunset: _parseDateOr(daily.sunset, i, date),
          uvIndexMax: _atOr(daily.uvIndexMax, i, 0) ?? 0,
          windSpeedMaxKmh: _atOr(daily.windSpeed10mMax, i, 0) ?? 0,
        ),
      );
    }

    return WeatherForecast(
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      utcOffsetSeconds: utcOffsetSeconds,
      current: domainCurrent,
      hourly: domainHourly,
      daily: domainDaily,
      fetchedAt: fetchedAt,
      airQuality: airQuality,
    );
  }

  static T? _atOr<T>(List<T?> list, int index, T? fallback) {
    if (index < 0 || index >= list.length) return fallback;
    return list[index] ?? fallback;
  }

  static DateTime _parseDateOr(
    List<String?> list,
    int index,
    DateTime fallback,
  ) {
    final raw = _atOr(list, index, null);
    if (raw == null || raw.isEmpty) return fallback;
    return DateTime.tryParse(raw) ?? fallback;
  }
}

/// DTO for the `current` block of Open-Meteo `/v1/forecast`.
@JsonSerializable(createToJson: false)
class OpenMeteoCurrentDto {
  /// Creates an [OpenMeteoCurrentDto].
  const OpenMeteoCurrentDto({
    required this.time,
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.apparentTemperature,
    required this.isDay,
    required this.precipitation,
    required this.weatherCode,
    required this.cloudCover,
    required this.surfacePressure,
    required this.windSpeed10m,
    required this.windDirection10m,
  });

  /// Parses an [OpenMeteoCurrentDto] from JSON.
  factory OpenMeteoCurrentDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoCurrentDtoFromJson(json);

  /// Observation timestamp string.
  final String time;

  /// Temperature at 2m (°C).
  @JsonKey(name: 'temperature_2m')
  final double temperature2m;

  /// Relative humidity (%).
  @JsonKey(name: 'relative_humidity_2m')
  final int relativeHumidity2m;

  /// Apparent temperature (°C).
  @JsonKey(name: 'apparent_temperature')
  final double apparentTemperature;

  /// `1` for day, `0` for night.
  @JsonKey(name: 'is_day')
  final int isDay;

  /// Precipitation (mm).
  final double precipitation;

  /// WMO weather code.
  @JsonKey(name: 'weather_code')
  final int weatherCode;

  /// Cloud cover (%).
  @JsonKey(name: 'cloud_cover')
  final int cloudCover;

  /// Surface pressure (hPa).
  @JsonKey(name: 'surface_pressure')
  final double surfacePressure;

  /// Wind speed at 10m (km/h).
  @JsonKey(name: 'wind_speed_10m')
  final double windSpeed10m;

  /// Wind direction at 10m (degrees).
  @JsonKey(name: 'wind_direction_10m')
  final int windDirection10m;
}

/// DTO for the `hourly` block of Open-Meteo `/v1/forecast`.
@JsonSerializable(createToJson: false)
class OpenMeteoHourlyDto {
  /// Creates an [OpenMeteoHourlyDto].
  const OpenMeteoHourlyDto({
    required this.time,
    required this.temperature2m,
    required this.apparentTemperature,
    required this.precipitationProbability,
    required this.weatherCode,
    required this.windSpeed10m,
    required this.isDay,
  });

  /// Parses an [OpenMeteoHourlyDto] from JSON.
  factory OpenMeteoHourlyDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoHourlyDtoFromJson(json);

  /// ISO-8601 hourly timestamps.
  final List<String> time;

  /// Hourly temperatures (°C).
  @JsonKey(name: 'temperature_2m')
  final List<double?> temperature2m;

  /// Hourly apparent temperatures (°C).
  @JsonKey(name: 'apparent_temperature')
  final List<double?> apparentTemperature;

  /// Hourly precipitation probabilities (%).
  @JsonKey(name: 'precipitation_probability')
  final List<int?> precipitationProbability;

  /// Hourly WMO weather codes.
  @JsonKey(name: 'weather_code')
  final List<int?> weatherCode;

  /// Hourly wind speeds (km/h).
  @JsonKey(name: 'wind_speed_10m')
  final List<double?> windSpeed10m;

  /// Hourly day/night flags (`1` or `0`).
  @JsonKey(name: 'is_day')
  final List<int?> isDay;
}

/// DTO for the `daily` block of Open-Meteo `/v1/forecast`.
@JsonSerializable(createToJson: false)
class OpenMeteoDailyDto {
  /// Creates an [OpenMeteoDailyDto].
  const OpenMeteoDailyDto({
    required this.time,
    required this.weatherCode,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.sunrise,
    required this.sunset,
    required this.uvIndexMax,
    required this.precipitationProbabilityMax,
    required this.windSpeed10mMax,
  });

  /// Parses an [OpenMeteoDailyDto] from JSON.
  factory OpenMeteoDailyDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoDailyDtoFromJson(json);

  /// ISO-8601 dates.
  final List<String> time;

  /// Daily WMO weather codes.
  @JsonKey(name: 'weather_code')
  final List<int?> weatherCode;

  /// Daily max temperatures (°C).
  @JsonKey(name: 'temperature_2m_max')
  final List<double?> temperature2mMax;

  /// Daily min temperatures (°C).
  @JsonKey(name: 'temperature_2m_min')
  final List<double?> temperature2mMin;

  /// Daily sunrise timestamps.
  final List<String?> sunrise;

  /// Daily sunset timestamps.
  final List<String?> sunset;

  /// Daily max UV index.
  @JsonKey(name: 'uv_index_max')
  final List<double?> uvIndexMax;

  /// Daily max precipitation probability (%).
  @JsonKey(name: 'precipitation_probability_max')
  final List<int?> precipitationProbabilityMax;

  /// Daily max wind speed (km/h).
  @JsonKey(name: 'wind_speed_10m_max')
  final List<double?> windSpeed10mMax;
}
