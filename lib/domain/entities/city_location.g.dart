// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CityLocation _$CityLocationFromJson(Map<String, dynamic> json) =>
    _CityLocation(
      id: json['id'] as String,
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      country: json['country'] as String?,
      adminRegion: json['adminRegion'] as String?,
      timezone: json['timezone'] as String?,
      isCurrentLocation: json['isCurrentLocation'] as bool? ?? false,
    );

Map<String, dynamic> _$CityLocationToJson(_CityLocation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'country': instance.country,
      'adminRegion': instance.adminRegion,
      'timezone': instance.timezone,
      'isCurrentLocation': instance.isCurrentLocation,
    };
