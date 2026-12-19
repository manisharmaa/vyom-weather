// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationSearchState {

/// Current search status.
 LocationSearchStatus get status;/// Current query string.
 String get query;/// Matching cities returned by Open-Meteo Geocoding.
 List<CityLocation> get results;/// Optional error details when [status] is [LocationSearchStatus.failure].
 AppFailure? get failure;
/// Create a copy of LocationSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationSearchStateCopyWith<LocationSearchState> get copyWith => _$LocationSearchStateCopyWithImpl<LocationSearchState>(this as LocationSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(results),failure);

@override
String toString() {
  return 'LocationSearchState(status: $status, query: $query, results: $results, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LocationSearchStateCopyWith<$Res>  {
  factory $LocationSearchStateCopyWith(LocationSearchState value, $Res Function(LocationSearchState) _then) = _$LocationSearchStateCopyWithImpl;
@useResult
$Res call({
 LocationSearchStatus status, String query, List<CityLocation> results, AppFailure? failure
});




}
/// @nodoc
class _$LocationSearchStateCopyWithImpl<$Res>
    implements $LocationSearchStateCopyWith<$Res> {
  _$LocationSearchStateCopyWithImpl(this._self, this._then);

  final LocationSearchState _self;
  final $Res Function(LocationSearchState) _then;

/// Create a copy of LocationSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? results = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LocationSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<CityLocation>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationSearchState].
extension LocationSearchStatePatterns on LocationSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationSearchState value)  $default,){
final _that = this;
switch (_that) {
case _LocationSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocationSearchStatus status,  String query,  List<CityLocation> results,  AppFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationSearchState() when $default != null:
return $default(_that.status,_that.query,_that.results,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocationSearchStatus status,  String query,  List<CityLocation> results,  AppFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _LocationSearchState():
return $default(_that.status,_that.query,_that.results,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocationSearchStatus status,  String query,  List<CityLocation> results,  AppFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _LocationSearchState() when $default != null:
return $default(_that.status,_that.query,_that.results,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _LocationSearchState implements LocationSearchState {
  const _LocationSearchState({this.status = LocationSearchStatus.initial, this.query = '', final  List<CityLocation> results = const <CityLocation>[], this.failure}): _results = results;
  

/// Current search status.
@override@JsonKey() final  LocationSearchStatus status;
/// Current query string.
@override@JsonKey() final  String query;
/// Matching cities returned by Open-Meteo Geocoding.
 final  List<CityLocation> _results;
/// Matching cities returned by Open-Meteo Geocoding.
@override@JsonKey() List<CityLocation> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

/// Optional error details when [status] is [LocationSearchStatus.failure].
@override final  AppFailure? failure;

/// Create a copy of LocationSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationSearchStateCopyWith<_LocationSearchState> get copyWith => __$LocationSearchStateCopyWithImpl<_LocationSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(_results),failure);

@override
String toString() {
  return 'LocationSearchState(status: $status, query: $query, results: $results, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$LocationSearchStateCopyWith<$Res> implements $LocationSearchStateCopyWith<$Res> {
  factory _$LocationSearchStateCopyWith(_LocationSearchState value, $Res Function(_LocationSearchState) _then) = __$LocationSearchStateCopyWithImpl;
@override @useResult
$Res call({
 LocationSearchStatus status, String query, List<CityLocation> results, AppFailure? failure
});




}
/// @nodoc
class __$LocationSearchStateCopyWithImpl<$Res>
    implements _$LocationSearchStateCopyWith<$Res> {
  __$LocationSearchStateCopyWithImpl(this._self, this._then);

  final _LocationSearchState _self;
  final $Res Function(_LocationSearchState) _then;

/// Create a copy of LocationSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? results = null,Object? failure = freezed,}) {
  return _then(_LocationSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LocationSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<CityLocation>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}


}

// dart format on
