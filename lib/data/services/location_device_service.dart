import 'package:geolocator/geolocator.dart';

/// Thin wrapper around [Geolocator] so location logic can be unit-tested cleanly.
class LocationDeviceService {
  /// Creates a [LocationDeviceService].
  const LocationDeviceService();

  /// Returns whether device location services (GPS) are enabled.
  Future<bool> isLocationServiceEnabled() =>
      Geolocator.isLocationServiceEnabled();

  /// Checks the current location permission status.
  Future<LocationPermission> checkPermission() => Geolocator.checkPermission();

  /// Requests location permission from the user.
  Future<LocationPermission> requestPermission() =>
      Geolocator.requestPermission();

  /// Fetches the current device position with low/city-level accuracy.
  Future<Position> getCurrentPosition() => Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.low,
      timeLimit: Duration(seconds: 10),
    ),
  );

  /// Returns the last known cached GPS position, if available.
  Future<Position?> getLastKnownPosition() =>
      Geolocator.getLastKnownPosition();

  /// Opens the OS application settings page.
  Future<bool> openAppSettings() => Geolocator.openAppSettings();

  /// Opens the OS device location settings page.
  Future<bool> openLocationSettings() => Geolocator.openLocationSettings();
}
