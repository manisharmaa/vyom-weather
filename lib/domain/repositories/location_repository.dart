import 'package:viom/core/utils/result.dart';
import 'package:viom/domain/entities/city_location.dart';

/// Contract for city search, GPS location resolution, and saved cities.
abstract interface class LocationRepository {
  /// Searches for cities matching [query].
  Future<Result<List<CityLocation>>> searchCities(String query);

  /// Resolves the device's current GPS coordinates into a [CityLocation].
  ///
  /// Returns a [Result] containing a typed `AppFailure` (such as
  /// `LocationServiceDisabledFailure` or `PermissionDeniedFailure`) if
  /// location access is unavailable.
  Future<Result<CityLocation>> getCurrentLocation();

  /// Loads the user's saved/pinned cities from local storage.
  Future<Result<List<CityLocation>>> getSavedLocations();

  /// Persists the given [locations] list to local storage.
  Future<Result<void>> saveLocations(List<CityLocation> locations);

  /// Returns the currently active [CityLocation], or `null` if none is saved.
  Future<CityLocation?> getActiveLocation();

  /// Persists the currently active [location].
  Future<Result<void>> setActiveLocation(CityLocation location);

  /// Opens the operating system's app settings page for location permissions.
  Future<bool> openAppSettings();

  /// Opens the operating system's location settings page.
  Future<bool> openLocationSettings();
}
