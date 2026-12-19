import 'package:json_annotation/json_annotation.dart';
import 'package:viom/domain/entities/air_quality.dart';

part 'open_meteo_air_quality_dto.g.dart';

/// Root DTO for Open-Meteo `/v1/air-quality` JSON responses.
@JsonSerializable(createToJson: false)
class OpenMeteoAirQualityDto {
  /// Creates an [OpenMeteoAirQualityDto].
  const OpenMeteoAirQualityDto({this.current});

  /// Parses an [OpenMeteoAirQualityDto] from JSON.
  factory OpenMeteoAirQualityDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoAirQualityDtoFromJson(json);

  /// Current air-quality measurements.
  final OpenMeteoAirQualityCurrentDto? current;

  /// Converts this DTO into a domain [AirQuality], or `null` if unavailable.
  AirQuality? toDomain() {
    final c = current;
    if (c == null) return null;

    final usAqi = c.usAqi ?? 0;
    return AirQuality(
      usAqi: usAqi,
      europeanAqi: c.europeanAqi ?? 0,
      pm25: c.pm25 ?? 0.0,
      pm10: c.pm10 ?? 0.0,
      category: _aqiCategory(usAqi),
    );
  }

  static String _aqiCategory(int usAqi) => switch (usAqi) {
    <= 50 => 'Good',
    <= 100 => 'Moderate',
    <= 150 => 'Unhealthy for Sensitive Groups',
    <= 200 => 'Unhealthy',
    <= 300 => 'Very Unhealthy',
    _ => 'Hazardous',
  };
}

/// DTO for the `current` block of Open-Meteo `/v1/air-quality`.
@JsonSerializable(createToJson: false)
class OpenMeteoAirQualityCurrentDto {
  /// Creates an [OpenMeteoAirQualityCurrentDto].
  const OpenMeteoAirQualityCurrentDto({
    this.usAqi,
    this.europeanAqi,
    this.pm25,
    this.pm10,
  });

  /// Parses an [OpenMeteoAirQualityCurrentDto] from JSON.
  factory OpenMeteoAirQualityCurrentDto.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoAirQualityCurrentDtoFromJson(json);

  /// US AQI value.
  @JsonKey(name: 'us_aqi')
  final int? usAqi;

  /// European AQI value.
  @JsonKey(name: 'european_aqi')
  final int? europeanAqi;

  /// PM2.5 concentration (µg/m³).
  @JsonKey(name: 'pm2_5')
  final double? pm25;

  /// PM10 concentration (µg/m³).
  final double? pm10;
}
