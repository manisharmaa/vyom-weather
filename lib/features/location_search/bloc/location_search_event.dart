/// Base class for all location search BLoC events.
sealed class LocationSearchEvent {
  const LocationSearchEvent();
}

/// Dispatched whenever the user types in the city search input.
final class SearchQueryChanged extends LocationSearchEvent {
  /// Creates a [SearchQueryChanged] event.
  const SearchQueryChanged(this.query);

  /// Raw search query string.
  final String query;
}

/// Dispatched when the user clears the search input.
final class SearchCleared extends LocationSearchEvent {
  /// Creates a [SearchCleared] event.
  const SearchCleared();
}
