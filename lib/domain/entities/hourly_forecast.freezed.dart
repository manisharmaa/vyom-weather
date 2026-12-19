// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hourly_forecast.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HourlyForecast {

/// Local or UTC timestamp for this hour.
 DateTime get time;/// Temperature in Celsius (°C).
 double get temperatureC;/// Apparent temperature in Celsius (°C).
 double get apparentTemperatureC;/// Probability of precipitation (0–100).
 int get precipitationProbability;/// WMO weather code (`0–99`).
 int get weatherCode;/// Human-readable condition label.
 String get conditionLabel;/// Semantic condition category.
 WeatherCondition get condition;/// Normalized icon key.
 String get iconKey;/// Whether this hour is during daytime.
 bool get isDay;/// Wind speed in km/h.
 double get windSpeedKmh;
/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyForecastCopyWith<HourlyForecast> get copyWith => _$HourlyForecastCopyWithImpl<HourlyForecast>(this as HourlyForecast, _$identity);

  /// Serializes this HourlyForecast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyForecast&&(identical(other.time, time) || other.time == time)&&(identical(other.temperatureC, temperatureC) || other.temperatureC == temperatureC)&&(identical(other.apparentTemperatureC, apparentTemperatureC) || other.apparentTemperatureC == apparentTemperatureC)&&(identical(other.precipitationProbability, precipitationProbability) || other.precipitationProbability == precipitationProbability)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,time,temperatureC,apparentTemperatureC,precipitationProbability,weatherCode,conditionLabel,condition,iconKey,isDay,windSpeedKmh);

@override
String toString() {
  return 'HourlyForecast(time: $time, temperatureC: $temperatureC, apparentTemperatureC: $apparentTemperatureC, precipitationProbability: $precipitationProbability, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, isDay: $isDay, windSpeedKmh: $windSpeedKmh)';
}


}

/// @nodoc
abstract mixin class $HourlyForecastCopyWith<$Res>  {
  factory $HourlyForecastCopyWith(HourlyForecast value, $Res Function(HourlyForecast) _then) = _$HourlyForecastCopyWithImpl;
@useResult
$Res call({
 DateTime time, double temperatureC, double apparentTemperatureC, int precipitationProbability, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, bool isDay, double windSpeedKmh
});




}
/// @nodoc
class _$HourlyForecastCopyWithImpl<$Res>
    implements $HourlyForecastCopyWith<$Res> {
  _$HourlyForecastCopyWithImpl(this._self, this._then);

  final HourlyForecast _self;
  final $Res Function(HourlyForecast) _then;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? temperatureC = null,Object? apparentTemperatureC = null,Object? precipitationProbability = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? isDay = null,Object? windSpeedKmh = null,}) {
  return _then(_self.copyWith(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,temperatureC: null == temperatureC ? _self.temperatureC : temperatureC // ignore: cast_nullable_to_non_nullable
as double,apparentTemperatureC: null == apparentTemperatureC ? _self.apparentTemperatureC : apparentTemperatureC // ignore: cast_nullable_to_non_nullable
as double,precipitationProbability: null == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HourlyForecast].
extension HourlyForecastPatterns on HourlyForecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HourlyForecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HourlyForecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HourlyForecast value)  $default,){
final _that = this;
switch (_that) {
case _HourlyForecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HourlyForecast value)?  $default,){
final _that = this;
switch (_that) {
case _HourlyForecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime time,  double temperatureC,  double apparentTemperatureC,  int precipitationProbability,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  double windSpeedKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HourlyForecast() when $default != null:
return $default(_that.time,_that.temperatureC,_that.apparentTemperatureC,_that.precipitationProbability,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.windSpeedKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime time,  double temperatureC,  double apparentTemperatureC,  int precipitationProbability,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  double windSpeedKmh)  $default,) {final _that = this;
switch (_that) {
case _HourlyForecast():
return $default(_that.time,_that.temperatureC,_that.apparentTemperatureC,_that.precipitationProbability,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.windSpeedKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime time,  double temperatureC,  double apparentTemperatureC,  int precipitationProbability,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  bool isDay,  double windSpeedKmh)?  $default,) {final _that = this;
switch (_that) {
case _HourlyForecast() when $default != null:
return $default(_that.time,_that.temperatureC,_that.apparentTemperatureC,_that.precipitationProbability,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.isDay,_that.windSpeedKmh);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HourlyForecast implements HourlyForecast {
  const _HourlyForecast({required this.time, required this.temperatureC, required this.apparentTemperatureC, required this.precipitationProbability, required this.weatherCode, required this.conditionLabel, required this.condition, required this.iconKey, required this.isDay, required this.windSpeedKmh});
  factory _HourlyForecast.fromJson(Map<String, dynamic> json) => _$HourlyForecastFromJson(json);

/// Local or UTC timestamp for this hour.
@override final  DateTime time;
/// Temperature in Celsius (°C).
@override final  double temperatureC;
/// Apparent temperature in Celsius (°C).
@override final  double apparentTemperatureC;
/// Probability of precipitation (0–100).
@override final  int precipitationProbability;
/// WMO weather code (`0–99`).
@override final  int weatherCode;
/// Human-readable condition label.
@override final  String conditionLabel;
/// Semantic condition category.
@override final  WeatherCondition condition;
/// Normalized icon key.
@override final  String iconKey;
/// Whether this hour is during daytime.
@override final  bool isDay;
/// Wind speed in km/h.
@override final  double windSpeedKmh;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyForecastCopyWith<_HourlyForecast> get copyWith => __$HourlyForecastCopyWithImpl<_HourlyForecast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlyForecastToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyForecast&&(identical(other.time, time) || other.time == time)&&(identical(other.temperatureC, temperatureC) || other.temperatureC == temperatureC)&&(identical(other.apparentTemperatureC, apparentTemperatureC) || other.apparentTemperatureC == apparentTemperatureC)&&(identical(other.precipitationProbability, precipitationProbability) || other.precipitationProbability == precipitationProbability)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.windSpeedKmh, windSpeedKmh) || other.windSpeedKmh == windSpeedKmh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,time,temperatureC,apparentTemperatureC,precipitationProbability,weatherCode,conditionLabel,condition,iconKey,isDay,windSpeedKmh);

@override
String toString() {
  return 'HourlyForecast(time: $time, temperatureC: $temperatureC, apparentTemperatureC: $apparentTemperatureC, precipitationProbability: $precipitationProbability, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, isDay: $isDay, windSpeedKmh: $windSpeedKmh)';
}


}

/// @nodoc
abstract mixin class _$HourlyForecastCopyWith<$Res> implements $HourlyForecastCopyWith<$Res> {
  factory _$HourlyForecastCopyWith(_HourlyForecast value, $Res Function(_HourlyForecast) _then) = __$HourlyForecastCopyWithImpl;
@override @useResult
$Res call({
 DateTime time, double temperatureC, double apparentTemperatureC, int precipitationProbability, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, bool isDay, double windSpeedKmh
});




}
/// @nodoc
class __$HourlyForecastCopyWithImpl<$Res>
    implements _$HourlyForecastCopyWith<$Res> {
  __$HourlyForecastCopyWithImpl(this._self, this._then);

  final _HourlyForecast _self;
  final $Res Function(_HourlyForecast) _then;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? temperatureC = null,Object? apparentTemperatureC = null,Object? precipitationProbability = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? isDay = null,Object? windSpeedKmh = null,}) {
  return _then(_HourlyForecast(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,temperatureC: null == temperatureC ? _self.temperatureC : temperatureC // ignore: cast_nullable_to_non_nullable
as double,apparentTemperatureC: null == apparentTemperatureC ? _self.apparentTemperatureC : apparentTemperatureC // ignore: cast_nullable_to_non_nullable
as double,precipitationProbability: null == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,windSpeedKmh: null == windSpeedKmh ? _self.windSpeedKmh : windSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
