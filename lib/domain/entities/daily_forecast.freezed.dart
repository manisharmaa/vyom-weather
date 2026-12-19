// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_forecast.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyForecast {

/// Calendar date for this forecast day.
 DateTime get date;/// Maximum temperature in Celsius (°C).
 double get maxTemperatureC;/// Minimum temperature in Celsius (°C).
 double get minTemperatureC;/// Maximum precipitation probability (0–100).
 int get precipitationProbabilityMax;/// WMO weather code (`0–99`).
 int get weatherCode;/// Human-readable condition label.
 String get conditionLabel;/// Semantic condition category.
 WeatherCondition get condition;/// Normalized icon key.
 String get iconKey;/// Sunrise timestamp.
 DateTime get sunrise;/// Sunset timestamp.
 DateTime get sunset;/// Maximum UV index for the day.
 double get uvIndexMax;/// Maximum wind speed in km/h.
 double get windSpeedMaxKmh;
/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyForecastCopyWith<DailyForecast> get copyWith => _$DailyForecastCopyWithImpl<DailyForecast>(this as DailyForecast, _$identity);

  /// Serializes this DailyForecast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyForecast&&(identical(other.date, date) || other.date == date)&&(identical(other.maxTemperatureC, maxTemperatureC) || other.maxTemperatureC == maxTemperatureC)&&(identical(other.minTemperatureC, minTemperatureC) || other.minTemperatureC == minTemperatureC)&&(identical(other.precipitationProbabilityMax, precipitationProbabilityMax) || other.precipitationProbabilityMax == precipitationProbabilityMax)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset)&&(identical(other.uvIndexMax, uvIndexMax) || other.uvIndexMax == uvIndexMax)&&(identical(other.windSpeedMaxKmh, windSpeedMaxKmh) || other.windSpeedMaxKmh == windSpeedMaxKmh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,maxTemperatureC,minTemperatureC,precipitationProbabilityMax,weatherCode,conditionLabel,condition,iconKey,sunrise,sunset,uvIndexMax,windSpeedMaxKmh);

@override
String toString() {
  return 'DailyForecast(date: $date, maxTemperatureC: $maxTemperatureC, minTemperatureC: $minTemperatureC, precipitationProbabilityMax: $precipitationProbabilityMax, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, sunrise: $sunrise, sunset: $sunset, uvIndexMax: $uvIndexMax, windSpeedMaxKmh: $windSpeedMaxKmh)';
}


}

/// @nodoc
abstract mixin class $DailyForecastCopyWith<$Res>  {
  factory $DailyForecastCopyWith(DailyForecast value, $Res Function(DailyForecast) _then) = _$DailyForecastCopyWithImpl;
@useResult
$Res call({
 DateTime date, double maxTemperatureC, double minTemperatureC, int precipitationProbabilityMax, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, DateTime sunrise, DateTime sunset, double uvIndexMax, double windSpeedMaxKmh
});




}
/// @nodoc
class _$DailyForecastCopyWithImpl<$Res>
    implements $DailyForecastCopyWith<$Res> {
  _$DailyForecastCopyWithImpl(this._self, this._then);

  final DailyForecast _self;
  final $Res Function(DailyForecast) _then;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? maxTemperatureC = null,Object? minTemperatureC = null,Object? precipitationProbabilityMax = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? sunrise = null,Object? sunset = null,Object? uvIndexMax = null,Object? windSpeedMaxKmh = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxTemperatureC: null == maxTemperatureC ? _self.maxTemperatureC : maxTemperatureC // ignore: cast_nullable_to_non_nullable
as double,minTemperatureC: null == minTemperatureC ? _self.minTemperatureC : minTemperatureC // ignore: cast_nullable_to_non_nullable
as double,precipitationProbabilityMax: null == precipitationProbabilityMax ? _self.precipitationProbabilityMax : precipitationProbabilityMax // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime,uvIndexMax: null == uvIndexMax ? _self.uvIndexMax : uvIndexMax // ignore: cast_nullable_to_non_nullable
as double,windSpeedMaxKmh: null == windSpeedMaxKmh ? _self.windSpeedMaxKmh : windSpeedMaxKmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyForecast].
extension DailyForecastPatterns on DailyForecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyForecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyForecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyForecast value)  $default,){
final _that = this;
switch (_that) {
case _DailyForecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyForecast value)?  $default,){
final _that = this;
switch (_that) {
case _DailyForecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  double maxTemperatureC,  double minTemperatureC,  int precipitationProbabilityMax,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  DateTime sunrise,  DateTime sunset,  double uvIndexMax,  double windSpeedMaxKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyForecast() when $default != null:
return $default(_that.date,_that.maxTemperatureC,_that.minTemperatureC,_that.precipitationProbabilityMax,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.sunrise,_that.sunset,_that.uvIndexMax,_that.windSpeedMaxKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  double maxTemperatureC,  double minTemperatureC,  int precipitationProbabilityMax,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  DateTime sunrise,  DateTime sunset,  double uvIndexMax,  double windSpeedMaxKmh)  $default,) {final _that = this;
switch (_that) {
case _DailyForecast():
return $default(_that.date,_that.maxTemperatureC,_that.minTemperatureC,_that.precipitationProbabilityMax,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.sunrise,_that.sunset,_that.uvIndexMax,_that.windSpeedMaxKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  double maxTemperatureC,  double minTemperatureC,  int precipitationProbabilityMax,  int weatherCode,  String conditionLabel,  WeatherCondition condition,  String iconKey,  DateTime sunrise,  DateTime sunset,  double uvIndexMax,  double windSpeedMaxKmh)?  $default,) {final _that = this;
switch (_that) {
case _DailyForecast() when $default != null:
return $default(_that.date,_that.maxTemperatureC,_that.minTemperatureC,_that.precipitationProbabilityMax,_that.weatherCode,_that.conditionLabel,_that.condition,_that.iconKey,_that.sunrise,_that.sunset,_that.uvIndexMax,_that.windSpeedMaxKmh);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyForecast implements DailyForecast {
  const _DailyForecast({required this.date, required this.maxTemperatureC, required this.minTemperatureC, required this.precipitationProbabilityMax, required this.weatherCode, required this.conditionLabel, required this.condition, required this.iconKey, required this.sunrise, required this.sunset, required this.uvIndexMax, required this.windSpeedMaxKmh});
  factory _DailyForecast.fromJson(Map<String, dynamic> json) => _$DailyForecastFromJson(json);

/// Calendar date for this forecast day.
@override final  DateTime date;
/// Maximum temperature in Celsius (°C).
@override final  double maxTemperatureC;
/// Minimum temperature in Celsius (°C).
@override final  double minTemperatureC;
/// Maximum precipitation probability (0–100).
@override final  int precipitationProbabilityMax;
/// WMO weather code (`0–99`).
@override final  int weatherCode;
/// Human-readable condition label.
@override final  String conditionLabel;
/// Semantic condition category.
@override final  WeatherCondition condition;
/// Normalized icon key.
@override final  String iconKey;
/// Sunrise timestamp.
@override final  DateTime sunrise;
/// Sunset timestamp.
@override final  DateTime sunset;
/// Maximum UV index for the day.
@override final  double uvIndexMax;
/// Maximum wind speed in km/h.
@override final  double windSpeedMaxKmh;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyForecastCopyWith<_DailyForecast> get copyWith => __$DailyForecastCopyWithImpl<_DailyForecast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyForecastToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyForecast&&(identical(other.date, date) || other.date == date)&&(identical(other.maxTemperatureC, maxTemperatureC) || other.maxTemperatureC == maxTemperatureC)&&(identical(other.minTemperatureC, minTemperatureC) || other.minTemperatureC == minTemperatureC)&&(identical(other.precipitationProbabilityMax, precipitationProbabilityMax) || other.precipitationProbabilityMax == precipitationProbabilityMax)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.conditionLabel, conditionLabel) || other.conditionLabel == conditionLabel)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset)&&(identical(other.uvIndexMax, uvIndexMax) || other.uvIndexMax == uvIndexMax)&&(identical(other.windSpeedMaxKmh, windSpeedMaxKmh) || other.windSpeedMaxKmh == windSpeedMaxKmh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,maxTemperatureC,minTemperatureC,precipitationProbabilityMax,weatherCode,conditionLabel,condition,iconKey,sunrise,sunset,uvIndexMax,windSpeedMaxKmh);

@override
String toString() {
  return 'DailyForecast(date: $date, maxTemperatureC: $maxTemperatureC, minTemperatureC: $minTemperatureC, precipitationProbabilityMax: $precipitationProbabilityMax, weatherCode: $weatherCode, conditionLabel: $conditionLabel, condition: $condition, iconKey: $iconKey, sunrise: $sunrise, sunset: $sunset, uvIndexMax: $uvIndexMax, windSpeedMaxKmh: $windSpeedMaxKmh)';
}


}

/// @nodoc
abstract mixin class _$DailyForecastCopyWith<$Res> implements $DailyForecastCopyWith<$Res> {
  factory _$DailyForecastCopyWith(_DailyForecast value, $Res Function(_DailyForecast) _then) = __$DailyForecastCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, double maxTemperatureC, double minTemperatureC, int precipitationProbabilityMax, int weatherCode, String conditionLabel, WeatherCondition condition, String iconKey, DateTime sunrise, DateTime sunset, double uvIndexMax, double windSpeedMaxKmh
});




}
/// @nodoc
class __$DailyForecastCopyWithImpl<$Res>
    implements _$DailyForecastCopyWith<$Res> {
  __$DailyForecastCopyWithImpl(this._self, this._then);

  final _DailyForecast _self;
  final $Res Function(_DailyForecast) _then;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? maxTemperatureC = null,Object? minTemperatureC = null,Object? precipitationProbabilityMax = null,Object? weatherCode = null,Object? conditionLabel = null,Object? condition = null,Object? iconKey = null,Object? sunrise = null,Object? sunset = null,Object? uvIndexMax = null,Object? windSpeedMaxKmh = null,}) {
  return _then(_DailyForecast(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxTemperatureC: null == maxTemperatureC ? _self.maxTemperatureC : maxTemperatureC // ignore: cast_nullable_to_non_nullable
as double,minTemperatureC: null == minTemperatureC ? _self.minTemperatureC : minTemperatureC // ignore: cast_nullable_to_non_nullable
as double,precipitationProbabilityMax: null == precipitationProbabilityMax ? _self.precipitationProbabilityMax : precipitationProbabilityMax // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,conditionLabel: null == conditionLabel ? _self.conditionLabel : conditionLabel // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime,uvIndexMax: null == uvIndexMax ? _self.uvIndexMax : uvIndexMax // ignore: cast_nullable_to_non_nullable
as double,windSpeedMaxKmh: null == windSpeedMaxKmh ? _self.windSpeedMaxKmh : windSpeedMaxKmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
