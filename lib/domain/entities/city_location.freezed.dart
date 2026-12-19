// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'city_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CityLocation {

/// Stable identifier (e.g. Open-Meteo ID or `gps_lat_lon`).
 String get id;/// Display name of the city or locality.
 String get name;/// Latitude in decimal degrees.
 double get latitude;/// Longitude in decimal degrees.
 double get longitude;/// Optional country name.
 String? get country;/// Optional state, province, or administrative region.
 String? get adminRegion;/// Optional IANA timezone identifier (e.g. `Asia/Kolkata`).
 String? get timezone;/// Whether this location represents the user's current GPS position.
 bool get isCurrentLocation;
/// Create a copy of CityLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityLocationCopyWith<CityLocation> get copyWith => _$CityLocationCopyWithImpl<CityLocation>(this as CityLocation, _$identity);

  /// Serializes this CityLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CityLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.country, country) || other.country == country)&&(identical(other.adminRegion, adminRegion) || other.adminRegion == adminRegion)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.isCurrentLocation, isCurrentLocation) || other.isCurrentLocation == isCurrentLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,latitude,longitude,country,adminRegion,timezone,isCurrentLocation);

@override
String toString() {
  return 'CityLocation(id: $id, name: $name, latitude: $latitude, longitude: $longitude, country: $country, adminRegion: $adminRegion, timezone: $timezone, isCurrentLocation: $isCurrentLocation)';
}


}

/// @nodoc
abstract mixin class $CityLocationCopyWith<$Res>  {
  factory $CityLocationCopyWith(CityLocation value, $Res Function(CityLocation) _then) = _$CityLocationCopyWithImpl;
@useResult
$Res call({
 String id, String name, double latitude, double longitude, String? country, String? adminRegion, String? timezone, bool isCurrentLocation
});




}
/// @nodoc
class _$CityLocationCopyWithImpl<$Res>
    implements $CityLocationCopyWith<$Res> {
  _$CityLocationCopyWithImpl(this._self, this._then);

  final CityLocation _self;
  final $Res Function(CityLocation) _then;

/// Create a copy of CityLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? country = freezed,Object? adminRegion = freezed,Object? timezone = freezed,Object? isCurrentLocation = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,adminRegion: freezed == adminRegion ? _self.adminRegion : adminRegion // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,isCurrentLocation: null == isCurrentLocation ? _self.isCurrentLocation : isCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CityLocation].
extension CityLocationPatterns on CityLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CityLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CityLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CityLocation value)  $default,){
final _that = this;
switch (_that) {
case _CityLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CityLocation value)?  $default,){
final _that = this;
switch (_that) {
case _CityLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double latitude,  double longitude,  String? country,  String? adminRegion,  String? timezone,  bool isCurrentLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CityLocation() when $default != null:
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.country,_that.adminRegion,_that.timezone,_that.isCurrentLocation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double latitude,  double longitude,  String? country,  String? adminRegion,  String? timezone,  bool isCurrentLocation)  $default,) {final _that = this;
switch (_that) {
case _CityLocation():
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.country,_that.adminRegion,_that.timezone,_that.isCurrentLocation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double latitude,  double longitude,  String? country,  String? adminRegion,  String? timezone,  bool isCurrentLocation)?  $default,) {final _that = this;
switch (_that) {
case _CityLocation() when $default != null:
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.country,_that.adminRegion,_that.timezone,_that.isCurrentLocation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CityLocation implements CityLocation {
  const _CityLocation({required this.id, required this.name, required this.latitude, required this.longitude, this.country, this.adminRegion, this.timezone, this.isCurrentLocation = false});
  factory _CityLocation.fromJson(Map<String, dynamic> json) => _$CityLocationFromJson(json);

/// Stable identifier (e.g. Open-Meteo ID or `gps_lat_lon`).
@override final  String id;
/// Display name of the city or locality.
@override final  String name;
/// Latitude in decimal degrees.
@override final  double latitude;
/// Longitude in decimal degrees.
@override final  double longitude;
/// Optional country name.
@override final  String? country;
/// Optional state, province, or administrative region.
@override final  String? adminRegion;
/// Optional IANA timezone identifier (e.g. `Asia/Kolkata`).
@override final  String? timezone;
/// Whether this location represents the user's current GPS position.
@override@JsonKey() final  bool isCurrentLocation;

/// Create a copy of CityLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CityLocationCopyWith<_CityLocation> get copyWith => __$CityLocationCopyWithImpl<_CityLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CityLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CityLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.country, country) || other.country == country)&&(identical(other.adminRegion, adminRegion) || other.adminRegion == adminRegion)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.isCurrentLocation, isCurrentLocation) || other.isCurrentLocation == isCurrentLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,latitude,longitude,country,adminRegion,timezone,isCurrentLocation);

@override
String toString() {
  return 'CityLocation(id: $id, name: $name, latitude: $latitude, longitude: $longitude, country: $country, adminRegion: $adminRegion, timezone: $timezone, isCurrentLocation: $isCurrentLocation)';
}


}

/// @nodoc
abstract mixin class _$CityLocationCopyWith<$Res> implements $CityLocationCopyWith<$Res> {
  factory _$CityLocationCopyWith(_CityLocation value, $Res Function(_CityLocation) _then) = __$CityLocationCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double latitude, double longitude, String? country, String? adminRegion, String? timezone, bool isCurrentLocation
});




}
/// @nodoc
class __$CityLocationCopyWithImpl<$Res>
    implements _$CityLocationCopyWith<$Res> {
  __$CityLocationCopyWithImpl(this._self, this._then);

  final _CityLocation _self;
  final $Res Function(_CityLocation) _then;

/// Create a copy of CityLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? country = freezed,Object? adminRegion = freezed,Object? timezone = freezed,Object? isCurrentLocation = null,}) {
  return _then(_CityLocation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,adminRegion: freezed == adminRegion ? _self.adminRegion : adminRegion // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,isCurrentLocation: null == isCurrentLocation ? _self.isCurrentLocation : isCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
