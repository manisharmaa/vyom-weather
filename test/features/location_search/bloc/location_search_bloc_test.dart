import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/utils/result.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/features/location_search/bloc/location_search_bloc.dart';
import 'package:viom/features/location_search/bloc/location_search_event.dart';
import 'package:viom/features/location_search/bloc/location_search_state.dart';

class MockLocationRepository extends Mock implements LocationRepository {}

void main() {
  late MockLocationRepository repository;

  const tokyo = CityLocation(
    id: '1850147',
    name: 'Tokyo',
    latitude: 35.6895,
    longitude: 139.6917,
    country: 'Japan',
  );

  setUp(() {
    repository = MockLocationRepository();
  });

  group('LocationSearchBloc', () {
    blocTest<LocationSearchBloc, LocationSearchState>(
      'debounces rapid typing and emits [loading, success] only for latest query',
      build: () {
        when(() => repository.searchCities('Tokyo')).thenAnswer(
          (_) async => const Success<List<CityLocation>>(<CityLocation>[tokyo]),
        );
        return LocationSearchBloc(
          locationRepository: repository,
          debounceDuration: const Duration(milliseconds: 50),
        );
      },
      act: (bloc) {
        bloc
          ..add(const SearchQueryChanged('To'))
          ..add(const SearchQueryChanged('Tok'))
          ..add(const SearchQueryChanged('Tokyo'));
      },
      wait: const Duration(milliseconds: 120),
      expect: () => const <LocationSearchState>[
        LocationSearchState(
          status: LocationSearchStatus.loading,
          query: 'Tokyo',
        ),
        LocationSearchState(
          status: LocationSearchStatus.success,
          query: 'Tokyo',
          results: <CityLocation>[tokyo],
        ),
      ],
      verify: (_) {
        verify(() => repository.searchCities('Tokyo')).called(1);
        verifyNever(() => repository.searchCities('To'));
        verifyNever(() => repository.searchCities('Tok'));
      },
    );

    blocTest<LocationSearchBloc, LocationSearchState>(
      'emits empty status when search returns no cities',
      build: () {
        when(() => repository.searchCities('Xyzabc')).thenAnswer(
          (_) async => const Success<List<CityLocation>>(<CityLocation>[]),
        );
        return LocationSearchBloc(
          locationRepository: repository,
          debounceDuration: const Duration(milliseconds: 20),
        );
      },
      act: (bloc) => bloc.add(const SearchQueryChanged('Xyzabc')),
      wait: const Duration(milliseconds: 60),
      expect: () => const <LocationSearchState>[
        LocationSearchState(
          status: LocationSearchStatus.loading,
          query: 'Xyzabc',
        ),
        LocationSearchState(
          status: LocationSearchStatus.empty,
          query: 'Xyzabc',
        ),
      ],
    );

    blocTest<LocationSearchBloc, LocationSearchState>(
      'emits failure when searchCities fails',
      build: () {
        when(() => repository.searchCities('Paris')).thenAnswer(
          (_) async => const FailureResult<List<CityLocation>>(
            NetworkFailure(),
          ),
        );
        return LocationSearchBloc(
          locationRepository: repository,
          debounceDuration: const Duration(milliseconds: 20),
        );
      },
      act: (bloc) => bloc.add(const SearchQueryChanged('Paris')),
      wait: const Duration(milliseconds: 60),
      expect: () => const <LocationSearchState>[
        LocationSearchState(
          status: LocationSearchStatus.loading,
          query: 'Paris',
        ),
        LocationSearchState(
          status: LocationSearchStatus.failure,
          query: 'Paris',
          failure: NetworkFailure(),
        ),
      ],
    );

    blocTest<LocationSearchBloc, LocationSearchState>(
      'SearchCleared resets to initial state',
      seed: () => const LocationSearchState(
        status: LocationSearchStatus.success,
        query: 'Tokyo',
        results: <CityLocation>[tokyo],
      ),
      build: () => LocationSearchBloc(locationRepository: repository),
      act: (bloc) => bloc.add(const SearchCleared()),
      expect: () => const <LocationSearchState>[LocationSearchState()],
    );
  });
}
