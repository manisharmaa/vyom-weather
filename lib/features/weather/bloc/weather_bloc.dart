import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/domain/repositories/weather_repository.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';
import 'package:viom/features/weather/bloc/weather_state.dart';

/// Orchestrates weather fetching, GPS location fallback, and pull-to-refresh.
class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  /// Creates a [WeatherBloc].
  WeatherBloc({
    required WeatherRepository weatherRepository,
    required LocationRepository locationRepository,
  }) : _weatherRepository = weatherRepository,
       _locationRepository = locationRepository,
       super(const WeatherState()) {
    on<WeatherStarted>(_onStarted);
    on<WeatherCitySelected>(_onCitySelected);
    on<WeatherCurrentLocationRequested>(_onCurrentLocationRequested);
    on<WeatherRefreshed>(_onRefreshed, transformer: droppable());
  }

  final WeatherRepository _weatherRepository;
  final LocationRepository _locationRepository;

  Future<void> _onStarted(
    WeatherStarted event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(status: WeatherStatus.loading, failure: null));

    final activeCity = await _locationRepository.getActiveLocation();
    if (activeCity != null) {
      if (activeCity.isCurrentLocation) {
        final gpsResult = await _locationRepository.getCurrentLocation();
        final resolvedCity = gpsResult.dataOrNull ?? activeCity;
        if (gpsResult.isSuccess) {
          await _locationRepository.setActiveLocation(resolvedCity);
        }
        await _fetchForCity(resolvedCity, emit: emit);
      } else {
        await _fetchForCity(activeCity, emit: emit);
      }
      return;
    }

    final gpsResult = await _locationRepository.getCurrentLocation();
    await gpsResult.when(
      success: (city) async {
        await _locationRepository.setActiveLocation(city);
        await _fetchForCity(city, emit: emit);
      },
      failure: (failure) async {
        emit(
          state.copyWith(
            status: WeatherStatus.failure,
            failure: failure,
          ),
        );
      },
    );
  }

  Future<void> _onCitySelected(
    WeatherCitySelected event,
    Emitter<WeatherState> emit,
  ) async {
    final hasForecast = state.forecast != null;
    emit(
      state.copyWith(
        status: hasForecast ? WeatherStatus.refreshing : WeatherStatus.loading,
        city: event.city,
        failure: null,
      ),
    );

    await _locationRepository.setActiveLocation(event.city);
    await _fetchForCity(event.city, emit: emit, forceRefresh: true);
  }

  Future<void> _onCurrentLocationRequested(
    WeatherCurrentLocationRequested event,
    Emitter<WeatherState> emit,
  ) async {
    final hasForecast = state.forecast != null;
    emit(
      state.copyWith(
        status: hasForecast ? WeatherStatus.refreshing : WeatherStatus.loading,
        failure: null,
      ),
    );

    final gpsResult = await _locationRepository.getCurrentLocation();
    await gpsResult.when(
      success: (city) async {
        await _locationRepository.setActiveLocation(city);
        await _fetchForCity(city, emit: emit, forceRefresh: true);
      },
      failure: (failure) async {
        emit(
          state.copyWith(
            status: WeatherStatus.failure,
            failure: failure,
          ),
        );
      },
    );
  }

  Future<void> _onRefreshed(
    WeatherRefreshed event,
    Emitter<WeatherState> emit,
  ) async {
    final city = state.city;
    if (city == null) {
      await _onStarted(const WeatherStarted(), emit);
      return;
    }

    emit(state.copyWith(status: WeatherStatus.refreshing, failure: null));
    await _fetchForCity(city, emit: emit, forceRefresh: true);
  }

  Future<void> _fetchForCity(
    CityLocation city, {
    required Emitter<WeatherState> emit,
    bool forceRefresh = false,
  }) async {
    final result = await _weatherRepository.getWeather(
      latitude: city.latitude,
      longitude: city.longitude,
      forceRefresh: forceRefresh,
    );

    result.when(
      success: (forecast) => emit(
        state.copyWith(
          status: WeatherStatus.success,
          city: city,
          forecast: forecast,
          isFromCache: forecast.isFromCache,
          failure: null,
        ),
      ),
      failure: (failure) => emit(
        state.copyWith(
          status: WeatherStatus.failure,
          city: city,
          failure: failure,
        ),
      ),
    );
  }

  /// Opens OS app settings via [LocationRepository] for permanent permission denials.
  Future<bool> openAppSettings() => _locationRepository.openAppSettings();

  /// Opens OS location settings via [LocationRepository] when GPS is disabled.
  Future<bool> openLocationSettings() =>
      _locationRepository.openLocationSettings();
}
