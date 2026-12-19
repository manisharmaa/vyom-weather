// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_weather.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CurrentWeather {

/// Air temperature at 2 meters in Celsius (°C).
 double get temperatureC;/// Apparent ("feels like") temperature in Celsius (°C).
 double get apparentTemperatureC;/// Relative humidity percentage (0–100).
 int get humidityPercent;/// Wind speed at 10 meters in km/h.
 double get windSpeedKmh;/// Wind direction in degrees (0–360).
 int get windDirectionDegrees;/// Surface atmospheric pressure in hPa.
 double get pressureHpa;/// Cloud cover percentage (0–100).
 int get cloudCoverPercent;/// Precipitation amount in mm.
 double get precipitationMm;/// WMO weather interpretation code (`0–99`).
 int get weatherCode;/// Human-readable condition label mapped from [weatherCode].
 String get conditionLabel;/// Semantic condition category for theming.
 WeatherCondition get condition;/// Normalized icon key accounting for day/night.
 String get iconKey;/// Whether it is currently daytime at the location.
 bool get isDay;/// Timestamp of the observation.
 DateTime get observedAt;/// UV index if available.
 double? get uvIndex;/// Visibility in meters if available.
 double? get visibilityMeters;
/// Create a copy of CurrentWeather
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentWeatherCopyWith<CurrentWeather> get copyWith => _$CurrentWeatherCopyWithImpl<CurrentWeather>(this as CurrentWeather, _$identity);

  /// Serializes this CurrentWeather to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentWeather&&(identical(other.temperatureC, temperatureC) || other.temperatureC == temperatureC)&&(identical(other.apparentTemperatureC, apparentTemperatureC) || other.apparentTemperatureC == apparentTemperatureC)&&(identical(other.humidityPercent, humidityPercent) || other.humidityPercent == humidityPercent)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.windDirectionDegrees, windDirectionDegrees) || other.windDirectionDegrees == windDirectionDegrees)&&(identical(other.pressureHpa, pressureHpa) || other.pressureHpa == pressureHpa)&&(identical(other.cloudCoverPercent, cloudCoverPercent) || other.cloudCoverPercent == cloudCoverPercent)&&(identical(other.precipitationMm, precipitationMm) || other.precipitationMm == precipitationMm)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex)&&(identical(other.visibilityMeters, visibilityMeters) || other.visibilityMeters == visibilityMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureC,apparentTemperatureC,humidityPercent,windSpeedKmh,windDirectionDegrees,pressureHpa,cloudCoverPercent,precipitationMm,weatherCode,conditionLabel,condition,iconKey,isDay,observedAt,uvIndex,visibilityMeters);

@override
String toString() {
  return 'CurrentWeather(temperatureC: $temperatureC, apparentTemperatureC: $apparentTemperatureC, humidityPercent: $humidityPercent, windSpeedKmh: $windSpeedKmh, windDirectionDegrees: $windDirectionDegrees, pressureHpa: $pressureHpa, cloudCoverPercent: $cloudCoverPercent, precipitationMm: $precipitationMm, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, isDay: $isDay, observedAt: $observedAt, uvIndex: $uvIndex, visibilityMeters: $visibilityMeters)';
}


}

/// @nodoc
abstract mixin class $CurrentWeatherCopyWith<$Res>  {
  factory $CurrentWeatherCopyWith(CurrentWeather value, $Res Function(CurrentWeather) _then) = _$CurrentWeatherCopyWithImpl;
@useResult
$Res call({
 double temperatureC, double apparentTemperatureC, int humidityPercent, double windSpeedKmh, int windDirectionDegrees, double pressureHpa, int cloudCoverPercent, double precipitationMm, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, bool isDay, DateTime observedAt, double? uvIndex, double? visibilityMeters
});




}
/// @nodoc
class _$CurrentWeatherCopyWithImpl<$Res>
    implements $CurrentWeatherCopyWith<$Res> {
  _$CurrentWeatherCopyWithImpl(this._self, this._then);

  final CurrentWeather _self;
  final $Res Function(CurrentWeather) _then;

/// Create a copy of CurrentWeather
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperatureC = null,Object? apparentTemperatureC = null,Object? humidityPercent = null,Object? windSpeedKmh = null,Object? windDirectionDegrees = null,Object? pressureHpa = null,Object? cloudCoverPercent = null,Object? precipitationMm = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? isDay = null,Object? observedAt = null,Object? uvIndex = freezed,Object? visibilityMeters = freezed,}) {
  return _then(_self.copyWith(
temperatureC: null == temperatureC ? _self.temperatureC : temperatureC // ignore: cast_nullable_to_non_nullable
as double,apparentTemperatureC: null == apparentTemperatureC ? _self.apparentTemperatureC : apparentTemperatureC // ignore: cast_nullable_to_non_nullable
as double,humidityPercent: null == humidityPercent ? _self.humidityPercent : humidityPercent // ignore: cast_nullable_to_non_nullable
as int,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,windDirectionDegrees: null == windDirectionDegrees ? _self.windDirectionDegrees : windDirectionDegrees // ignore: cast_nullable_to_non_nullable
as int,pressureHpa: null == pressureHpa ? _self.pressureHpa : pressureHpa // ignore: cast_nullable_to_non_nullable
as double,cloudCoverPercent: null == cloudCoverPercent ? _self.cloudCoverPercent : cloudCoverPercent // ignore: cast_nullable_to_non_nullable
as int,precipitationMm: null == precipitationMm ? _self.precipitationMm : precipitationMm // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,visibilityMeters: freezed == visibilityMeters ? _self.visibilityMeters : visibilityMeters // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrentWeather].
extension CurrentWeatherPatterns on CurrentWeather {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrentWeather value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrentWeather() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrentWeather value)  $default,){
final _that = this;
switch (_that) {
case _CurrentWeather():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrentWeather value)?  $default,){
final _that = this;
switch (_that) {
case _CurrentWeather() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temperatureC,  double apparentTemperatureC,  int humidityPercent,  double windSpeedKmh,  int windDirectionDegrees,  double pressureHpa,  int cloudCoverPercent,  double precipitationMm,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  DateTime observedAt,  double? uvIndex,  double? visibilityMeters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrentWeather() when $default != null:
return $default(_that.temperatureC,_that.apparentTemperatureC,_that.humidityPercent,_that.windSpeedKmh,_that.windDirectionDegrees,_that.pressureHpa,_that.cloudCoverPercent,_that.precipitationMm,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.observedAt,_that.uvIndex,_that.visibilityMeters);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temperatureC,  double apparentTemperatureC,  int humidityPercent,  double windSpeedKmh,  int windDirectionDegrees,  double pressureHpa,  int cloudCoverPercent,  double precipitationMm,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  DateTime observedAt,  double? uvIndex,  double? visibilityMeters)  $default,) {final _that = this;
switch (_that) {
case _CurrentWeather():
return $default(_that.temperatureC,_that.apparentTemperatureC,_that.humidityPercent,_that.windSpeedKmh,_that.windDirectionDegrees,_that.pressureHpa,_that.cloudCoverPercent,_that.precipitationMm,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.observedAt,_that.uvIndex,_that.visibilityMeters);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temperatureC,  double apparentTemperatureC,  int humidityPercent,  double windSpeedKmh,  int windDirectionDegrees,  double pressureHpa,  int cloudCoverPercent,  double precipitationMm,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  DateTime observedAt,  double? uvIndex,  double? visibilityMeters)?  $default,) {final _that = this;
switch (_that) {
case _CurrentWeather() when $default != null:
return $default(_that.temperatureC,_that.apparentTemperatureC,_that.humidityPercent,_that.windSpeedKmh,_that.windDirectionDegrees,_that.pressureHpa,_that.cloudCoverPercent,_that.precipitationMm,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.observedAt,_that.uvIndex,_that.visibilityMeters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CurrentWeather implements CurrentWeather {
  const _CurrentWeather({required this.temperatureC, required this.apparentTemperatureC, required this.humidityPercent, required this.windSpeedKmh, required this.windDirectionDegrees, required this.pressureHpa, required this.cloudCoverPercent, required this.precipitationMm, required this.weatherCode, required this.conditionLabel, required this.condition, required this.iconKey, required this.isDay, required this.observedAt, this.uvIndex, this.visibilityMeters});
  factory _CurrentWeather.fromJson(Map<String, dynamic> json) => _$CurrentWeatherFromJson(json);

/// Air temperature at 2 meters in Celsius (°C).
@override final  double temperatureC;
/// Apparent ("feels like") temperature in Celsius (°C).
@override final  double apparentTemperatureC;
/// Relative humidity percentage (0–100).
@override final  int humidityPercent;
/// Wind speed at 10 meters in km/h.
@override final  double windSpeedKmh;
/// Wind direction in degrees (0–360).
@override final  int windDirectionDegrees;
/// Surface atmospheric pressure in hPa.
@override final  double pressureHpa;
/// Cloud cover percentage (0–100).
@override final  int cloudCoverPercent;
/// Precipitation amount in mm.
@override final  double precipitationMm;
/// WMO weather interpretation code (`0–99`).
@override final  int weatherCode;
/// Human-readable condition label mapped from [weatherCode].
@override final  String conditionLabel;
/// Semantic condition category for theming.
@override final  WeatherCondition condition;
/// Normalized icon key accounting for day/night.
@override final  String iconKey;
/// Whether it is currently daytime at the location.
@override final  bool isDay;
/// Timestamp of the observation.
@override final  DateTime observedAt;
/// UV index if available.
@override final  double? uvIndex;
/// Visibility in meters if available.
@override final  double? visibilityMeters;

/// Create a copy of CurrentWeather
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentWeatherCopyWith<_CurrentWeather> get copyWith => __$CurrentWeatherCopyWithImpl<_CurrentWeather>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrentWeatherToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentWeather&&(identical(other.temperatureC, temperatureC) || other.temperatureC == temperatureC)&&(identical(other.apparentTemperatureC, apparentTemperatureC) || other.apparentTemperatureC == apparentTemperatureC)&&(identical(other.humidityPercent, humidityPercent) || other.humidityPercent == humidityPercent)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh)&&(identical(other.windDirectionDegrees, windDirectionDegrees) || other.windDirectionDegrees == windDirectionDegrees)&&(identical(other.pressureHpa, pressureHpa) || other.pressureHpa == pressureHpa)&&(identical(other.cloudCoverPercent, cloudCoverPercent) || other.cloudCoverPercent == cloudCoverPercent)&&(identical(other.precipitationMm, precipitationMm) || other.precipitationMm == precipitationMm)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex)&&(identical(other.visibilityMeters, visibilityMeters) || other.visibilityMeters == visibilityMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureC,apparentTemperatureC,humidityPercent,windSpeedKmh,windDirectionDegrees,pressureHpa,cloudCoverPercent,precipitationMm,weatherCode,conditionLabel,condition,iconKey,isDay,observedAt,uvIndex,visibilityMeters);

@override
String toString() {
  return 'CurrentWeather(temperatureC: $temperatureC, apparentTemperatureC: $apparentTemperatureC, humidityPercent: $humidityPercent, windSpeedKmh: $windSpeedKmh, windDirectionDegrees: $windDirectionDegrees, pressureHpa: $pressureHpa, cloudCoverPercent: $cloudCoverPercent, precipitationMm: $precipitationMm, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, isDay: $isDay, observedAt: $observedAt, uvIndex: $uvIndex, visibilityMeters: $visibilityMeters)';
}


}

/// @nodoc
abstract mixin class _$CurrentWeatherCopyWith<$Res> implements $CurrentWeatherCopyWith<$Res> {
  factory _$CurrentWeatherCopyWith(_CurrentWeather value, $Res Function(_CurrentWeather) _then) = __$CurrentWeatherCopyWithImpl;
@override @useResult
$Res call({
 double temperatureC, double apparentTemperatureC, int humidityPercent, double windSpeedKmh, int windDirectionDegrees, double pressureHpa, int cloudCoverPercent, double precipitationMm, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, bool isDay, DateTime observedAt, double? uvIndex, double? visibilityMeters
});




}
/// @nodoc
class __$CurrentWeatherCopyWithImpl<$Res>
    implements _$CurrentWeatherCopyWith<$Res> {
  __$CurrentWeatherCopyWithImpl(this._self, this._then);

  final _CurrentWeather _self;
  final $Res Function(_CurrentWeather) _then;

/// Create a copy of CurrentWeather
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperatureC = null,Object? apparentTemperatureC = null,Object? humidityPercent = null,Object? windSpeedKmh = null,Object? windDirectionDegrees = null,Object? pressureHpa = null,Object? cloudCoverPercent = null,Object? precipitationMm = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? isDay = null,Object? observedAt = null,Object? uvIndex = freezed,Object? visibilityMeters = freezed,}) {
  return _then(_CurrentWeather(
temperatureC: null == temperatureC ? _self.temperatureC : temperatureC // ignore: cast_nullable_to_non_nullable
as double,apparentTemperatureC: null == apparentTemperatureC ? _self.apparentTemperatureC : apparentTemperatureC // ignore: cast_nullable_to_non_nullable
as double,humidityPercent: null == humidityPercent ? _self.humidityPercent : humidityPercent // ignore: cast_nullable_to_non_nullable
as int,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,windDirectionDegrees: null == windDirectionDegrees ? _self.windDirectionDegrees : windDirectionDegrees // ignore: cast_nullable_to_non_nullable
as int,pressureHpa: null == pressureHpa ? _self.pressureHpa : pressureHpa // ignore: cast_nullable_to_non_nullable
as double,cloudCoverPercent: null == cloudCoverPercent ? _self.cloudCoverPercent : cloudCoverPercent // ignore: cast_nullable_to_non_nullable
as int,precipitationMm: null == precipitationMm ? _self.precipitationMm : precipitationMm // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,visibilityMeters: freezed == visibilityMeters ? _self.visibilityMeters : visibilityMeters // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
