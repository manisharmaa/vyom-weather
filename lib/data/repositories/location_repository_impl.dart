import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/error/dio_error_mapper.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/data/services/geocoding_remote_service.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/data/services/location_device_service.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/repositories/location_repository.dart';

/// Repository handling city search, GPS coordinates, and saved locations.
class LocationRepositoryImpl implements LocationRepository {
  /// Creates a [LocationRepositoryImpl].
  LocationRepositoryImpl({
    required GeocodingRemoteService geocodingService,
    required LocationDeviceService deviceService,
    required LocalStorageService localStorage,
  }) : _geocodingService = geocodingService,
       _deviceService = deviceService,
       _localStorage = localStorage;

  final GeocodingRemoteService _geocodingService;
  final LocationDeviceService _deviceService;
  final LocalStorageService _localStorage;

  @override
  Future<Result<List<CityLocation>>> searchCities(String query) async {
    try {
      final dtos = await _geocodingService.searchCities(query);
      return Success<List<CityLocation>>(
        dtos.map((dto) => dto.toDomain()).toList(),
      );
    } on Object catch (error) {
      return FailureResult<List<CityLocation>>(DioErrorMapper.map(error));
    }
  }

  @override
  Future<Result<CityLocation>> getCurrentLocation() async {
    try {
      final serviceEnabled = await _deviceService.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const FailureResult<CityLocation>(
          LocationServiceDisabledFailure(),
        );
      }

      var permission = await _deviceService.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await _deviceService.requestPermission();
        if (permission == LocationPermission.denied) {
          return const FailureResult<CityLocation>(PermissionDeniedFailure());
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const FailureResult<CityLocation>(
          PermissionDeniedFailure(
            isPermanent: true,
            message:
                'Location permission is permanently denied. Enable it in Settings or search for a city.',
          ),
        );
      }

      final position = await _resolvePosition();
      if (position == null) {
        return const FailureResult<CityLocation>(
          LocationServiceDisabledFailure(
            message: 'Unable to determine your current GPS coordinates.',
          ),
        );
      }

      return Success<CityLocation>(
        CityLocation(
          id: 'gps_${position.latitude.toStringAsFixed(2)}_${position.longitude.toStringAsFixed(2)}',
          name: 'Current Location',
          latitude: position.latitude,
          longitude: position.longitude,
          isCurrentLocation: true,
        ),
      );
    } on Object catch (error) {
      return FailureResult<CityLocation>(UnknownFailure(cause: error));
    }
  }

  Future<Position?> _resolvePosition() async {
    try {
      return await _deviceService.getCurrentPosition();
    } on TimeoutException {
      return _deviceService.getLastKnownPosition();
    } on Object catch (_) {
      return _deviceService.getLastKnownPosition();
    }
  }

  @override
  Future<Result<List<CityLocation>>> getSavedLocations() async {
    try {
      return Success<List<CityLocation>>(_localStorage.getSavedLocations());
    } on Object catch (error) {
      return FailureResult<List<CityLocation>>(CacheFailure(cause: error));
    }
  }

  @override
  Future<Result<void>> saveLocations(List<CityLocation> locations) async {
    try {
      await _localStorage.saveLocations(locations);
      return const Success<void>(null);
    } on Object catch (error) {
      return FailureResult<void>(CacheFailure(cause: error));
    }
  }

  @override
  Future<CityLocation?> getActiveLocation() async {
    try {
      return _localStorage.getActiveLocation();
    } on Object catch (_) {
      return null;
    }
  }

  @override
  Future<Result<void>> setActiveLocation(CityLocation location) async {
    try {
      await _localStorage.saveActiveLocation(location);
      return const Success<void>(null);
    } on Object catch (error) {
      return FailureResult<void>(CacheFailure(cause: error));
    }
  }

  @override
  Future<bool> openAppSettings() => _deviceService.openAppSettings();

  @override
  Future<bool> openLocationSettings() => _deviceService.openLocationSettings();
}
