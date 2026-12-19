/// Base class for all typed domain and infrastructure failures in Viom.
///
/// Using a `sealed` hierarchy lets the presentation layer handle every failure
/// case exhaustively while keeping low-level exceptions (`DioException`, etc.)
/// isolated inside the data layer.
sealed class AppFailure {
  /// Creates an [AppFailure] with a user-safe [message] and optional [cause].
  const AppFailure({required this.message, this.cause});

  /// Human-readable message suitable for UI display.
  final String message;

  /// Optional underlying exception or diagnostic object for logging.
  final Object? cause;

  @override
  String toString() => 'AppFailure(message: $message, cause: $cause)';
}

/// Failure caused by missing internet connectivity or DNS lookup errors.
final class NetworkFailure extends AppFailure {
  /// Creates a [NetworkFailure].
  const NetworkFailure({
    super.message = 'No internet connection. Check your network and try again.',
    super.cause,
  });
}

/// Failure caused by a request exceeding its connection or response timeout.
final class TimeoutFailure extends AppFailure {
  /// Creates a [TimeoutFailure].
  const TimeoutFailure({
    super.message = 'The weather service took too long to respond.',
    super.cause,
  });
}

/// Failure returned by a remote API with an HTTP error status code.
final class ServerFailure extends AppFailure {
  /// Creates a [ServerFailure] with an optional HTTP [statusCode].
  const ServerFailure({
    super.message = 'Weather service is temporarily unavailable.',
    this.statusCode,
    super.cause,
  });

  /// HTTP status code returned by the server, if available.
  final int? statusCode;
}

/// Failure raised when an API payload or cached JSON cannot be parsed.
final class ParsingFailure extends AppFailure {
  /// Creates a [ParsingFailure].
  const ParsingFailure({
    super.message = 'Received unexpected weather data format.',
    super.cause,
  });
}

/// Failure raised when device location services are turned off or unavailable.
final class LocationServiceDisabledFailure extends AppFailure {
  /// Creates a [LocationServiceDisabledFailure].
  const LocationServiceDisabledFailure({
    super.message =
        'Location services are turned off. Enable GPS or search for a city.',
    super.cause,
  });
}

/// Failure raised when location permissions are denied.
final class PermissionDeniedFailure extends AppFailure {
  /// Creates a [PermissionDeniedFailure].
  const PermissionDeniedFailure({
    super.message =
        'Location permission was denied. You can search for a city manually.',
    this.isPermanent = false,
    super.cause,
  });

  /// Whether the user permanently denied location permissions.
  final bool isPermanent;
}

/// Failure raised when reading or writing local cache/preferences fails.
final class CacheFailure extends AppFailure {
  /// Creates a [CacheFailure].
  const CacheFailure({
    super.message = 'Could not read saved local data.',
    super.cause,
  });
}

/// Fallback failure for unexpected errors.
final class UnknownFailure extends AppFailure {
  /// Creates an [UnknownFailure].
  const UnknownFailure({
    super.message = 'Something went wrong. Please try again.',
    super.cause,
  });
}
