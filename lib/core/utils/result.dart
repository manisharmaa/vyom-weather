import 'package:viom/core/error/app_failure.dart';

/// Represents the outcome of an operation that can either succeed with [T]
/// or fail with a typed [AppFailure].
sealed class Result<T> {
  /// Creates a [Result].
  const Result();

  /// Pattern-matches on [Success] and [FailureResult].
  R when<R>({
    required R Function(T data) success,
    required R Function(AppFailure failure) failure,
  }) => switch (this) {
    Success<T>(:final data) => success(data),
    FailureResult<T>(failure: final err) => failure(err),
  };

  /// Returns `true` when this result is a [Success].
  bool get isSuccess => this is Success<T>;

  /// Returns the data when successful, or `null` on failure.
  T? get dataOrNull => switch (this) {
    Success<T>(:final data) => data,
    FailureResult<T>() => null,
  };

  /// Returns the failure when failed, or `null` on success.
  AppFailure? get failureOrNull => switch (this) {
    Success<T>() => null,
    FailureResult<T>(:final failure) => failure,
  };
}

/// Successful [Result] holding [data].
final class Success<T> extends Result<T> {
  /// Creates a [Success] wrapping [data].
  const Success(this.data);

  /// The returned value.
  final T data;
}

/// Failed [Result] holding a typed [AppFailure].
final class FailureResult<T> extends Result<T> {
  /// Creates a [FailureResult] wrapping [failure].
  const FailureResult(this.failure);

  /// The typed failure describing what went wrong.
  final AppFailure failure;
}
