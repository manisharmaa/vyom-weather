// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'air_quality.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AirQuality {

/// US Air Quality Index (0–500).
 int get usAqi;/// European Air Quality Index (0–100+).
 int get europeanAqi;/// Fine particulate matter (PM2.5) in µg/m³.
 double get pm25;/// Coarse particulate matter (PM10) in µg/m³.
 double get pm10;/// Human-readable AQI category (e.g., "Good", "Moderate").
 String get category;
/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AirQualityCopyWith<AirQuality> get copyWith => _$AirQualityCopyWithImpl<AirQuality>(this as AirQuality, _$identity);

  /// Serializes this AirQuality to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AirQuality&&(identical(other.usAqi, usAqi) || other.usAqi == usAqi)&&(identical(other.europeanAqi, europeanAqi) || other.europeanAqi == europeanAqi)&&(identical(other.pm25, pm25) || other.pm25 == pm25)&&(identical(other.pm10, pm10) || other.pm10 == pm10)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usAqi,europeanAqi,pm25,pm10,category);

@override
String toString() {
  return 'AirQuality(usAqi: $usAqi, europeanAqi: $europeanAqi, pm25: $pm25, pm10: $pm10, category: $category)';
}


}

/// @nodoc
abstract mixin class $AirQualityCopyWith<$Res>  {
  factory $AirQualityCopyWith(AirQuality value, $Res Function(AirQuality) _then) = _$AirQualityCopyWithImpl;
@useResult
$Res call({
 int usAqi, int europeanAqi, double pm25, double pm10, String category
});




}
/// @nodoc
class _$AirQualityCopyWithImpl<$Res>
    implements $AirQualityCopyWith<$Res> {
  _$AirQualityCopyWithImpl(this._self, this._then);

  final AirQuality _self;
  final $Res Function(AirQuality) _then;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? usAqi = null,Object? europeanAqi = null,Object? pm25 = null,Object? pm10 = null,Object? category = null,}) {
  return _then(_self.copyWith(
usAqi: null == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as int,europeanAqi: null == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as int,pm25: null == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double,pm10: null == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AirQuality].
extension AirQualityPatterns on AirQuality {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AirQuality value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AirQuality() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AirQuality value)  $default,){
final _that = this;
switch (_that) {
case _AirQuality():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AirQuality value)?  $default,){
final _that = this;
switch (_that) {
case _AirQuality() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int usAqi,  int europeanAqi,  double pm25,  double pm10,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AirQuality() when $default != null:
return $default(_that.usAqi,_that.europeanAqi,_that.pm25,_that.pm10,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int usAqi,  int europeanAqi,  double pm25,  double pm10,  String category)  $default,) {final _that = this;
switch (_that) {
case _AirQuality():
return $default(_that.usAqi,_that.europeanAqi,_that.pm25,_that.pm10,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int usAqi,  int europeanAqi,  double pm25,  double pm10,  String category)?  $default,) {final _that = this;
switch (_that) {
case _AirQuality() when $default != null:
return $default(_that.usAqi,_that.europeanAqi,_that.pm25,_that.pm10,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AirQuality implements AirQuality {
  const _AirQuality({required this.usAqi, required this.europeanAqi, required this.pm25, required this.pm10, required this.category});
  factory _AirQuality.fromJson(Map<String, dynamic> json) => _$AirQualityFromJson(json);

/// US Air Quality Index (0–500).
@override final  int usAqi;
/// European Air Quality Index (0–100+).
@override final  int europeanAqi;
/// Fine particulate matter (PM2.5) in µg/m³.
@override final  double pm25;
/// Coarse particulate matter (PM10) in µg/m³.
@override final  double pm10;
/// Human-readable AQI category (e.g., "Good", "Moderate").
@override final  String category;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AirQualityCopyWith<_AirQuality> get copyWith => __$AirQualityCopyWithImpl<_AirQuality>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AirQualityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AirQuality&&(identical(other.usAqi, usAqi) || other.usAqi == usAqi)&&(identical(other.europeanAqi, europeanAqi) || other.europeanAqi == europeanAqi)&&(identical(other.pm25, pm25) || other.pm25 == pm25)&&(identical(other.pm10, pm10) || other.pm10 == pm10)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usAqi,europeanAqi,pm25,pm10,category);

@override
String toString() {
  return 'AirQuality(usAqi: $usAqi, europeanAqi: $europeanAqi, pm25: $pm25, pm10: $pm10, category: $category)';
}


}

/// @nodoc
abstract mixin class _$AirQualityCopyWith<$Res> implements $AirQualityCopyWith<$Res> {
  factory _$AirQualityCopyWith(_AirQuality value, $Res Function(_AirQuality) _then) = __$AirQualityCopyWithImpl;
@override @useResult
$Res call({
 int usAqi, int europeanAqi, double pm25, double pm10, String category
});




}
/// @nodoc
class __$AirQualityCopyWithImpl<$Res>
    implements _$AirQualityCopyWith<$Res> {
  __$AirQualityCopyWithImpl(this._self, this._then);

  final _AirQuality _self;
  final $Res Function(_AirQuality) _then;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? usAqi = null,Object? europeanAqi = null,Object? pm25 = null,Object? pm10 = null,Object? category = null,}) {
  return _then(_AirQuality(
usAqi: null == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as int,europeanAqi: null == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as int,pm25: null == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double,pm10: null == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
