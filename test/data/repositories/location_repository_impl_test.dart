import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/data/models/geocoding_city_dto.dart';
import 'package:viom/data/repositories/location_repository_impl.dart';
import 'package:viom/data/services/geocoding_remote_service.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/data/services/location_device_service.dart';
import 'package:viom/domain/entities/city_location.dart';

class MockGeocodingRemoteService extends Mock
    implements GeocodingRemoteService {}

class MockLocationDeviceService extends Mock implements LocationDeviceService {}

class MockLocalStorageService extends Mock implements LocalStorageService {}

void main() {
  late MockGeocodingRemoteService geocodingService;
  late MockLocationDeviceService deviceService;
  late MockLocalStorageService localStorage;
  late LocationRepositoryImpl repository;

  setUp(() {
    geocodingService = MockGeocodingRemoteService();
    deviceService = MockLocationDeviceService();
    localStorage = MockLocalStorageService();
    repository = LocationRepositoryImpl(
      geocodingService: geocodingService,
      deviceService: deviceService,
      localStorage: localStorage,
    );
  });

  group('LocationRepositoryImpl', () {
    test('searchCities maps GeocodingCityDto results to CityLocation', () async {
      when(() => geocodingService.searchCities('Tokyo')).thenAnswer(
        (_) async => const <GeocodingCityDto>[
          GeocodingCityDto(
            id: 1850147,
            name: 'Tokyo',
            latitude: 35.6895,
            longitude: 139.6917,
            country: 'Japan',
          ),
        ],
      );

      final result = await repository.searchCities('Tokyo');

      expect(result, isA<Success<List<CityLocation>>>());
      expect(result.dataOrNull!.single.name, 'Tokyo');
    });

    test('getCurrentLocation returns LocationServiceDisabledFailure when GPS is off', () async {
      when(() => deviceService.isLocationServiceEnabled()).thenAnswer(
        (_) async => false,
      );

      final result = await repository.getCurrentLocation();

      expect(result, isA<FailureResult<CityLocation>>());
      expect(result.failureOrNull, isA<LocationServiceDisabledFailure>());
    });

    test('getCurrentLocation returns PermissionDeniedFailure when deniedForever', () async {
      when(() => deviceService.isLocationServiceEnabled()).thenAnswer(
        (_) async => true,
      );
      when(() => deviceService.checkPermission()).thenAnswer(
        (_) async => LocationPermission.deniedForever,
      );

      final result = await repository.getCurrentLocation();

      expect(result, isA<FailureResult<CityLocation>>());
      final failure = result.failureOrNull! as PermissionDeniedFailure;
      expect(failure.isPermanent, isTrue);
    });

    test('getCurrentLocation returns GPS CityLocation when granted', () async {
      when(() => deviceService.isLocationServiceEnabled()).thenAnswer(
        (_) async => true,
      );
      when(() => deviceService.checkPermission()).thenAnswer(
        (_) async => LocationPermission.whileInUse,
      );
      when(() => deviceService.getCurrentPosition()).thenAnswer(
        (_) async => Position(
          longitude: 77.21,
          latitude: 28.61,
          timestamp: DateTime.utc(2026),
          accuracy: 10,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        ),
      );

      final result = await repository.getCurrentLocation();

      expect(result, isA<Success<CityLocation>>());
      final city = result.dataOrNull!;
      expect(city.isCurrentLocation, isTrue);
      expect(city.latitude, 28.61);
      expect(city.longitude, 77.21);
    });
  });
}
