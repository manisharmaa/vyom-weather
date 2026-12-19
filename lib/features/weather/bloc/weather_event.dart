import 'package:viom/domain/entities/city_location.dart';

/// Base class for all weather BLoC events.
sealed class WeatherEvent {
  const WeatherEvent();
}

/// Dispatched on app startup to load the active or current GPS location weather.
final class WeatherStarted extends WeatherEvent {
  /// Creates a [WeatherStarted] event.
  const WeatherStarted();
}

/// Dispatched when the user selects or switches to a specific [city].
final class WeatherCitySelected extends WeatherEvent {
  /// Creates a [WeatherCitySelected] event.
  const WeatherCitySelected(this.city);

  /// Selected target city.
  final CityLocation city;
}

/// Dispatched when the user explicitly requests weather for their GPS location.
final class WeatherCurrentLocationRequested extends WeatherEvent {
  /// Creates a [WeatherCurrentLocationRequested] event.
  const WeatherCurrentLocationRequested();
}

/// Dispatched on pull-to-refresh or retry to force a live network fetch.
final class WeatherRefreshed extends WeatherEvent {
  /// Creates a [WeatherRefreshed] event.
  const WeatherRefreshed();
}
