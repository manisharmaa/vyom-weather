import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:viom/core/network/dio_client.dart';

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

  // Phase 3 will register Data Services & Repository implementations here.
}
