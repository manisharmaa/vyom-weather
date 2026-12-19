import 'package:freezed_annotation/freezed_annotation.dart';

part 'air_quality.freezed.dart';
part 'air_quality.g.dart';

/// Air quality metrics for a location.
@freezed
abstract class AirQuality with _$AirQuality {
  /// Creates an [AirQuality] snapshot.
  const factory AirQuality({
    /// US Air Quality Index (0–500).
    required int usAqi,

    /// European Air Quality Index (0–100+).
    required int europeanAqi,

    /// Fine particulate matter (PM2.5) in µg/m³.
    required double pm25,

    /// Coarse particulate matter (PM10) in µg/m³.
    required double pm10,

    /// Human-readable AQI category (e.g., "Good", "Moderate").
    required String category,
  }) = _AirQuality;

  /// Creates an [AirQuality] from a JSON map.
  factory AirQuality.fromJson(Map<String, dynamic> json) =>
      _$AirQualityFromJson(json);
}
