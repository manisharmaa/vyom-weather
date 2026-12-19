// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeatherSettings {

 TemperatureUnit get temperatureUnit; WindSpeedUnit get windSpeedUnit; PressureUnit get pressureUnit; AppThemeMode get themeMode;
/// Create a copy of WeatherSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherSettingsCopyWith<WeatherSettings> get copyWith => _$WeatherSettingsCopyWithImpl<WeatherSettings>(this as WeatherSettings, _$identity);

  /// Serializes this WeatherSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherSettings&&(identical(other.temperatureUnit, temperatureUnit) || other.temperatureUnit == temperatureUnit)&&(identical(other.windSpeedUnit, windSpeedUnit) || other.windSpeedUnit == windSpeedUnit)&&(identical(other.pressureUnit, pressureUnit) || other.pressureUnit == pressureUnit)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureUnit,windSpeedUnit,pressureUnit,themeMode);

@override
String toString() {
  return 'WeatherSettings(temperatureUnit: $temperatureUnit, windSpeedUnit: $windSpeedUnit, pressureUnit: $pressureUnit, themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $WeatherSettingsCopyWith<$Res>  {
  factory $WeatherSettingsCopyWith(WeatherSettings value, $Res Function(WeatherSettings) _then) = _$WeatherSettingsCopyWithImpl;
@useResult
$Res call({
 TemperatureUnit temperatureUnit, WindSpeedUnit windSpeedUnit, PressureUnit pressureUnit, AppThemeMode themeMode
});




}
/// @nodoc
class _$WeatherSettingsCopyWithImpl<$Res>
    implements $WeatherSettingsCopyWith<$Res> {
  _$WeatherSettingsCopyWithImpl(this._self, this._then);

  final WeatherSettings _self;
  final $Res Function(WeatherSettings) _then;

/// Create a copy of WeatherSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperatureUnit = null,Object? windSpeedUnit = null,Object? pressureUnit = null,Object? themeMode = null,}) {
  return _then(_self.copyWith(
temperatureUnit: null == temperatureUnit ? _self.temperatureUnit : temperatureUnit // ignore: cast_nullable_to_non_nullable
as TemperatureUnit,windSpeedUnit: null == windSpeedUnit ? _self.windSpeedUnit : windSpeedUnit // ignore: cast_nullable_to_non_nullable
as WindSpeedUnit,pressureUnit: null == pressureUnit ? _self.pressureUnit : pressureUnit // ignore: cast_nullable_to_non_nullable
as PressureUnit,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherSettings].
extension WeatherSettingsPatterns on WeatherSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherSettings value)  $default,){
final _that = this;
switch (_that) {
case _WeatherSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherSettings value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TemperatureUnit temperatureUnit,  WindSpeedUnit windSpeedUnit,  PressureUnit pressureUnit,  AppThemeMode themeMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherSettings() when $default != null:
return $default(_that.temperatureUnit,_that.windSpeedUnit,_that.pressureUnit,_that.themeMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TemperatureUnit temperatureUnit,  WindSpeedUnit windSpeedUnit,  PressureUnit pressureUnit,  AppThemeMode themeMode)  $default,) {final _that = this;
switch (_that) {
case _WeatherSettings():
return $default(_that.temperatureUnit,_that.windSpeedUnit,_that.pressureUnit,_that.themeMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TemperatureUnit temperatureUnit,  WindSpeedUnit windSpeedUnit,  PressureUnit pressureUnit,  AppThemeMode themeMode)?  $default,) {final _that = this;
switch (_that) {
case _WeatherSettings() when $default != null:
return $default(_that.temperatureUnit,_that.windSpeedUnit,_that.pressureUnit,_that.themeMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeatherSettings implements WeatherSettings {
  const _WeatherSettings({this.temperatureUnit = TemperatureUnit.celsius, this.windSpeedUnit = WindSpeedUnit.kmh, this.pressureUnit = PressureUnit.hpa, this.themeMode = AppThemeMode.system});
  factory _WeatherSettings.fromJson(Map<String, dynamic> json) => _$WeatherSettingsFromJson(json);

@override@JsonKey() final  TemperatureUnit temperatureUnit;
@override@JsonKey() final  WindSpeedUnit windSpeedUnit;
@override@JsonKey() final  PressureUnit pressureUnit;
@override@JsonKey() final  AppThemeMode themeMode;

/// Create a copy of WeatherSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherSettingsCopyWith<_WeatherSettings> get copyWith => __$WeatherSettingsCopyWithImpl<_WeatherSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeatherSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherSettings&&(identical(other.temperatureUnit, temperatureUnit) || other.temperatureUnit == temperatureUnit)&&(identical(other.windSpeedUnit, windSpeedUnit) || other.windSpeedUnit == windSpeedUnit)&&(identical(other.pressureUnit, pressureUnit) || other.pressureUnit == pressureUnit)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperatureUnit,windSpeedUnit,pressureUnit,themeMode);

@override
String toString() {
  return 'WeatherSettings(temperatureUnit: $temperatureUnit, windSpeedUnit: $windSpeedUnit, pressureUnit: $pressureUnit, themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class _$WeatherSettingsCopyWith<$Res> implements $WeatherSettingsCopyWith<$Res> {
  factory _$WeatherSettingsCopyWith(_WeatherSettings value, $Res Function(_WeatherSettings) _then) = __$WeatherSettingsCopyWithImpl;
@override @useResult
$Res call({
 TemperatureUnit temperatureUnit, WindSpeedUnit windSpeedUnit, PressureUnit pressureUnit, AppThemeMode themeMode
});




}
/// @nodoc
class __$WeatherSettingsCopyWithImpl<$Res>
    implements _$WeatherSettingsCopyWith<$Res> {
  __$WeatherSettingsCopyWithImpl(this._self, this._then);

  final _WeatherSettings _self;
  final $Res Function(_WeatherSettings) _then;

/// Create a copy of WeatherSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperatureUnit = null,Object? windSpeedUnit = null,Object? pressureUnit = null,Object? themeMode = null,}) {
  return _then(_WeatherSettings(
temperatureUnit: null == temperatureUnit ? _self.temperatureUnit : temperatureUnit // ignore: cast_nullable_to_non_nullable
as TemperatureUnit,windSpeedUnit: null == windSpeedUnit ? _self.windSpeedUnit : windSpeedUnit // ignore: cast_nullable_to_non_nullable
as WindSpeedUnit,pressureUnit: null == pressureUnit ? _self.pressureUnit : pressureUnit // ignore: cast_nullable_to_non_nullable
as PressureUnit,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,
  ));
}


}

// dart format on
