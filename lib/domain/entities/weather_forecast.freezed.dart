// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_forecast.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeatherForecast {

/// Latitude of the forecast grid point.
 double get latitude;/// Longitude of the forecast grid point.
 double get longitude;/// IANA timezone string returned by the provider.
 String get timezone;/// UTC offset in seconds for the location.
 int get utcOffsetSeconds;/// Current weather conditions.
 CurrentWeather get current;/// Hourly forecast entries (typically 24–48 hours).
 List<HourlyForecast> get hourly;/// Daily forecast entries (typically 7 days).
 List<DailyForecast> get daily;/// UTC timestamp when this forecast was fetched from the network.
 DateTime get fetchedAt;/// Optional air quality metrics (null if AQI endpoint failed).
 AirQuality? get airQuality;/// Whether this forecast was served from local offline cache.
 bool get isFromCache;
/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherForecastCopyWith<WeatherForecast> get copyWith => _$WeatherForecastCopyWithImpl<WeatherForecast>(this as WeatherForecast, _$identity);

  /// Serializes this WeatherForecast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherForecast&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.utcOffsetSeconds, utcOffsetSeconds) || other.utcOffsetSeconds == utcOffsetSeconds)&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.hourly, hourly)&&const DeepCollectionEquality().equals(other.daily, daily)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.airQuality, airQuality) || other.airQuality == airQuality)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,timezone,utcOffsetSeconds,current,const DeepCollectionEquality().hash(hourly),const DeepCollectionEquality().hash(daily),fetchedAt,airQuality,isFromCache);

@override
String toString() {
  return 'WeatherForecast(latitude: $latitude, longitude: $longitude, timezone: $timezone, utcOffsetSeconds: $utcOffsetSeconds, current: $current, hourly: $hourly, daily: $daily, fetchedAt: $fetchedAt, airQuality: $airQuality, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class $WeatherForecastCopyWith<$Res>  {
  factory $WeatherForecastCopyWith(WeatherForecast value, $Res Function(WeatherForecast) _then) = _$WeatherForecastCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String timezone, int utcOffsetSeconds, CurrentWeather current, List<HourlyForecast> hourly, List<DailyForecast> daily, DateTime fetchedAt, AirQuality? airQuality, bool isFromCache
});


$CurrentWeatherCopyWith<$Res> get current;$AirQualityCopyWith<$Res>? get airQuality;

}
/// @nodoc
class _$WeatherForecastCopyWithImpl<$Res>
    implements $WeatherForecastCopyWith<$Res> {
  _$WeatherForecastCopyWithImpl(this._self, this._then);

  final WeatherForecast _self;
  final $Res Function(WeatherForecast) _then;

/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? timezone = null,Object? utcOffsetSeconds = null,Object? current = null,Object? hourly = null,Object? daily = null,Object? fetchedAt = null,Object? airQuality = freezed,Object? isFromCache = null,}) {
  return _then(_self.copyWith(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentWeather,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<HourlyForecast>,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyForecast>,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,airQuality: freezed == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as AirQuality?,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentWeatherCopyWith<$Res> get current {
  
  return $CurrentWeatherCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res>? get airQuality {
    if (_self.airQuality == null) {
    return null;
  }

  return $AirQualityCopyWith<$Res>(_self.airQuality!, (value) {
    return _then(_self.copyWith(airQuality: value));
  });
}
}


/// Adds pattern-matching-related methods to [WeatherForecast].
extension WeatherForecastPatterns on WeatherForecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherForecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherForecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherForecast value)  $default,){
final _that = this;
switch (_that) {
case _WeatherForecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherForecast value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherForecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String timezone,  int utcOffsetSeconds,  CurrentWeather current,  List<HourlyForecast> hourly,  List<DailyForecast> daily,  DateTime fetchedAt,  AirQuality? airQuality,  bool isFromCache)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherForecast() when $default != null:
return $default(_that.latitude,_that.longitude,_that.timezone,_that.utcOffsetSeconds,_that.current,_that.hourly,_that.daily,_that.fetchedAt,_that.airQuality,_that.isFromCache);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String timezone,  int utcOffsetSeconds,  CurrentWeather current,  List<HourlyForecast> hourly,  List<DailyForecast> daily,  DateTime fetchedAt,  AirQuality? airQuality,  bool isFromCache)  $default,) {final _that = this;
switch (_that) {
case _WeatherForecast():
return $default(_that.latitude,_that.longitude,_that.timezone,_that.utcOffsetSeconds,_that.current,_that.hourly,_that.daily,_that.fetchedAt,_that.airQuality,_that.isFromCache);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String timezone,  int utcOffsetSeconds,  CurrentWeather current,  List<HourlyForecast> hourly,  List<DailyForecast> daily,  DateTime fetchedAt,  AirQuality? airQuality,  bool isFromCache)?  $default,) {final _that = this;
switch (_that) {
case _WeatherForecast() when $default != null:
return $default(_that.latitude,_that.longitude,_that.timezone,_that.utcOffsetSeconds,_that.current,_that.hourly,_that.daily,_that.fetchedAt,_that.airQuality,_that.isFromCache);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeatherForecast implements WeatherForecast {
  const _WeatherForecast({required this.latitude, required this.longitude, required this.timezone, required this.utcOffsetSeconds, required this.current, required final  List<HourlyForecast> hourly, required final  List<DailyForecast> daily, required this.fetchedAt, this.airQuality, this.isFromCache = false}): _hourly = hourly,_daily = daily;
  factory _WeatherForecast.fromJson(Map<String, dynamic> json) => _$WeatherForecastFromJson(json);

/// Latitude of the forecast grid point.
@override final  double latitude;
/// Longitude of the forecast grid point.
@override final  double longitude;
/// IANA timezone string returned by the provider.
@override final  String timezone;
/// UTC offset in seconds for the location.
@override final  int utcOffsetSeconds;
/// Current weather conditions.
@override final  CurrentWeather current;
/// Hourly forecast entries (typically 24–48 hours).
 final  List<HourlyForecast> _hourly;
/// Hourly forecast entries (typically 24–48 hours).
@override List<HourlyForecast> get hourly {
  if (_hourly is EqualUnmodifiableListView) return _hourly;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hourly);
}

/// Daily forecast entries (typically 7 days).
 final  List<DailyForecast> _daily;
/// Daily forecast entries (typically 7 days).
@override List<DailyForecast> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}

/// UTC timestamp when this forecast was fetched from the network.
@override final  DateTime fetchedAt;
/// Optional air quality metrics (null if AQI endpoint failed).
@override final  AirQuality? airQuality;
/// Whether this forecast was served from local offline cache.
@override@JsonKey() final  bool isFromCache;

/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherForecastCopyWith<_WeatherForecast> get copyWith => __$WeatherForecastCopyWithImpl<_WeatherForecast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeatherForecastToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherForecast&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.utcOffsetSeconds, utcOffsetSeconds) || other.utcOffsetSeconds == utcOffsetSeconds)&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other._hourly, _hourly)&&const DeepCollectionEquality().equals(other._daily, _daily)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.airQuality, airQuality) || other.airQuality == airQuality)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,timezone,utcOffsetSeconds,current,const DeepCollectionEquality().hash(_hourly),const DeepCollectionEquality().hash(_daily),fetchedAt,airQuality,isFromCache);

@override
String toString() {
  return 'WeatherForecast(latitude: $latitude, longitude: $longitude, timezone: $timezone, utcOffsetSeconds: $utcOffsetSeconds, current: $current, hourly: $hourly, daily: $daily, fetchedAt: $fetchedAt, airQuality: $airQuality, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class _$WeatherForecastCopyWith<$Res> implements $WeatherForecastCopyWith<$Res> {
  factory _$WeatherForecastCopyWith(_WeatherForecast value, $Res Function(_WeatherForecast) _then) = __$WeatherForecastCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String timezone, int utcOffsetSeconds, CurrentWeather current, List<HourlyForecast> hourly, List<DailyForecast> daily, DateTime fetchedAt, AirQuality? airQuality, bool isFromCache
});


@override $CurrentWeatherCopyWith<$Res> get current;@override $AirQualityCopyWith<$Res>? get airQuality;

}
/// @nodoc
class __$WeatherForecastCopyWithImpl<$Res>
    implements _$WeatherForecastCopyWith<$Res> {
  __$WeatherForecastCopyWithImpl(this._self, this._then);

  final _WeatherForecast _self;
  final $Res Function(_WeatherForecast) _then;

/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? timezone = null,Object? utcOffsetSeconds = null,Object? current = null,Object? hourly = null,Object? daily = null,Object? fetchedAt = null,Object? airQuality = freezed,Object? isFromCache = null,}) {
  return _then(_WeatherForecast(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentWeather,hourly: null == hourly ? _self._hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<HourlyForecast>,daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyForecast>,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,airQuality: freezed == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as AirQuality?,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentWeatherCopyWith<$Res> get current {
  
  return $CurrentWeatherCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of WeatherForecast
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res>? get airQuality {
    if (_self.airQuality == null) {
    return null;
  }

  return $AirQualityCopyWith<$Res>(_self.airQuality!, (value) {
    return _then(_self.copyWith(airQuality: value));
  });
}
}

// dart format on
