import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/features/location_search/bloc/location_search_event.dart';
import 'package:viom/features/location_search/bloc/location_search_state.dart';

/// Debounced, restartable city search BLoC backed by [LocationRepository].
class LocationSearchBloc
    extends Bloc<LocationSearchEvent, LocationSearchState> {
  /// Creates a [LocationSearchBloc].
  LocationSearchBloc({
    required LocationRepository locationRepository,
    Duration debounceDuration = const Duration(milliseconds: 350),
  }) : _locationRepository = locationRepository,
       super(const LocationSearchState()) {
    on<SearchQueryChanged>(
      _onQueryChanged,
      transformer: _debounceRestartable(debounceDuration),
    );
    on<SearchCleared>(_onCleared);
  }

  final LocationRepository _locationRepository;

  EventTransformer<T> _debounceRestartable<T>(Duration duration) {
    return (events, mapper) =>
        restartable<T>().call(events.debounce(duration), mapper);
  }

  Future<void> _onQueryChanged(
    SearchQueryChanged event,
    Emitter<LocationSearchState> emit,
  ) async {
    final trimmed = event.query.trim();
    if (trimmed.isEmpty) {
      emit(const LocationSearchState());
      return;
    }

    if (trimmed.length < 2) {
      emit(
        state.copyWith(
          status: LocationSearchStatus.initial,
          query: event.query,
          results: const <CityLocation>[],
          failure: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: LocationSearchStatus.loading,
        query: event.query,
        failure: null,
      ),
    );

    final result = await _locationRepository.searchCities(trimmed);
    result.when(
      success: (cities) {
        if (cities.isEmpty) {
          emit(
            state.copyWith(
              status: LocationSearchStatus.empty,
              results: const <CityLocation>[],
              failure: null,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: LocationSearchStatus.success,
              results: cities,
              failure: null,
            ),
          );
        }
      },
      failure: (failure) => emit(
        state.copyWith(
          status: LocationSearchStatus.failure,
          failure: failure,
        ),
      ),
    );
  }

  void _onCleared(
    SearchCleared event,
    Emitter<LocationSearchState> emit,
  ) {
    emit(const LocationSearchState());
  }
}
