import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:viom/core/network/dio_client.dart';
import 'package:viom/data/repositories/location_repository_impl.dart';
import 'package:viom/data/repositories/settings_repository_impl.dart';
import 'package:viom/data/repositories/weather_repository_impl.dart';
import 'package:viom/data/services/geocoding_remote_service.dart';
import 'package:viom/data/services/local_storage_service.dart';
import 'package:viom/data/services/location_device_service.dart';
import 'package:viom/data/services/weather_remote_service.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/domain/repositories/settings_repository.dart';
import 'package:viom/domain/repositories/weather_repository.dart';

/// Global service locator for infrastructure singletons and repositories.
///
/// Services and Repositories live here so they are easily injected into
/// BLoCs/Cubits and mocked cleanly in tests. BLoCs themselves are scoped to
/// the widget tree via `BlocProvider` / `MultiBlocProvider`.
final GetIt sl = GetIt.instance;

/// Initializes core asynchronous dependencies and registers singletons.
Future<void> initServiceLocator() async {
  if (!sl.isRegistered<SharedPreferences>()) {
    final prefs = await SharedPreferences.getInstance();
    sl.registerSingleton<SharedPreferences>(prefs);
  }

  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(DioClient.new);
  }

  if (!sl.isRegistered<Dio>()) {
    sl.registerLazySingleton<Dio>(() => sl<DioClient>().instance);
  }

  // Services
  if (!sl.isRegistered<LocalStorageService>()) {
    sl.registerLazySingleton<LocalStorageService>(
      () => LocalStorageService(sl<SharedPreferences>()),
    );
  }

  if (!sl.isRegistered<WeatherRemoteService>()) {
    sl.registerLazySingleton<WeatherRemoteService>(
      () => WeatherRemoteService(sl<Dio>()),
    );
  }

  if (!sl.isRegistered<GeocodingRemoteService>()) {
    sl.registerLazySingleton<GeocodingRemoteService>(
      () => GeocodingRemoteService(sl<Dio>()),
    );
  }

  if (!sl.isRegistered<LocationDeviceService>()) {
    sl.registerLazySingleton<LocationDeviceService>(
      LocationDeviceService.new,
    );
  }

  // Repositories
  if (!sl.isRegistered<WeatherRepository>()) {
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(
        remoteService: sl<WeatherRemoteService>(),
        localStorage: sl<LocalStorageService>(),
      ),
    );
  }

  if (!sl.isRegistered<LocationRepository>()) {
    sl.registerLazySingleton<LocationRepository>(
      () => LocationRepositoryImpl(
        geocodingService: sl<GeocodingRemoteService>(),
        deviceService: sl<LocationDeviceService>(),
        localStorage: sl<LocalStorageService>(),
      ),
    );
  }

  if (!sl.isRegistered<SettingsRepository>()) {
    sl.registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(
        localStorage: sl<LocalStorageService>(),
      ),
    );
  }
}
