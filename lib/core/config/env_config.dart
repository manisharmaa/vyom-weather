/// Compile-time environment configuration loaded via `--dart-define-from-file`.
abstract final class EnvConfig {
  /// Active environment name (e.g., `dev`, `staging`, `prod`).
  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  /// Optional API key for secondary/keyed weather providers.
  ///
  /// Open-Meteo is used by default and does not require an API key.
  static const String weatherApiKey = String.fromEnvironment('WEATHER_API_KEY');

  /// Whether verbose HTTP logging is enabled.
  static const bool enableHttpLogs = bool.fromEnvironment(
    'ENABLE_HTTP_LOGS',
    defaultValue: true,
  );
}
