import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/di/service_locator.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/features/location_search/bloc/location_search_bloc.dart';
import 'package:viom/features/location_search/bloc/location_search_event.dart';
import 'package:viom/features/location_search/bloc/location_search_state.dart';
import 'package:viom/features/weather/bloc/weather_bloc.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';

/// Debounced city search screen matching the Vyom Stitch `city_search` design.
class LocationSearchPage extends StatefulWidget {
  /// Creates a [LocationSearchPage].
  const LocationSearchPage({super.key, this.searchBloc});

  /// Optional [LocationSearchBloc] override for testing.
  final LocationSearchBloc? searchBloc;

  @override
  State<LocationSearchPage> createState() => _LocationSearchPageState();
}

class _LocationSearchPageState extends State<LocationSearchPage> {
  final TextEditingController _controller = TextEditingController();
  late final LocationSearchBloc _bloc = widget.searchBloc ??
      LocationSearchBloc(locationRepository: sl<LocationRepository>());

  static const List<String> _quickCities = <String>[
    'Jaipur',
    'New Delhi',
    'Mumbai',
    'Bengaluru',
    'London',
    'Tokyo',
  ];

  @override
  void dispose() {
    _controller.dispose();
    if (widget.searchBloc == null) {
      unawaited(_bloc.close());
    }
    super.dispose();
  }

  void _selectCity(BuildContext context, CityLocation city) {
    context.read<WeatherBloc>().add(WeatherCitySelected(city));
    context.pop();
  }

  void _useCurrentLocation(BuildContext context) {
    context.read<WeatherBloc>().add(const WeatherCurrentLocationRequested());
    context.pop();
  }

  void _applyQuickSearch(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    _bloc.add(SearchQueryChanged(query));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor =
        isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest;

    return BlocProvider<LocationSearchBloc>.value(
      value: _bloc,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppSpacing.gutterXl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Contextual Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageMargin,
                    AppSpacing.gutterLg,
                    AppSpacing.pageMargin,
                    AppSpacing.gutterMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      Material(
                        color: cardColor,
                        shape: CircleBorder(
                          side: BorderSide(color: scheme.outlineVariant),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => context.pop(),
                          child: SizedBox(
                            width: 40,
                            height: 40,
                            child: Icon(
                              Icons.arrow_back_rounded,
                              size: 20,
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Vyom',
                            style: AppTypography.labelMd(scheme.onSurfaceVariant),
                          ),
                          Text(
                            'City Search',
                            style: AppTypography.headlineMd(scheme.onSurface),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageMargin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Search Input
                      BlocBuilder<LocationSearchBloc, LocationSearchState>(
                        buildWhen: (prev, curr) => prev.query != curr.query,
                        builder: (context, state) {
                          return TextField(
                            controller: _controller,
                            autofocus: true,
                            textInputAction: TextInputAction.search,
                            onChanged: (value) =>
                                _bloc.add(SearchQueryChanged(value)),
                            decoration: InputDecoration(
                              hintText: 'Search city or region...',
                              hintStyle: AppTypography.bodyMd(
                                scheme.onSurfaceVariant,
                              ),
                              filled: true,
                              fillColor: cardColor,
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: scheme.onSurfaceVariant,
                              ),
                              suffixIcon: _controller.text.isNotEmpty
                                  ? IconButton(
                                      tooltip: 'Clear search',
                                      icon: const Icon(Icons.close_rounded),
                                      onPressed: () {
                                        _controller.clear();
                                        _bloc.add(const SearchCleared());
                                      },
                                    )
                                  : null,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterLg,
                                vertical: AppSpacing.gutterMd,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                borderSide: BorderSide(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                borderSide: BorderSide(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                borderSide: BorderSide(
                                  color: scheme.primary,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),

                      // Use Current Location Shortcut
                      Material(
                        color: cardColor,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          side: BorderSide(color: scheme.outlineVariant),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => _useCurrentLocation(context),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.gutterLg,
                              vertical: AppSpacing.gutterMd,
                            ),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: scheme.secondaryContainer,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.my_location_rounded,
                                    size: 20,
                                    color: scheme.primary,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'Use Current Location',
                                        style: AppTypography.labelLg(
                                          scheme.onSurface,
                                        ),
                                      ),
                                      Text(
                                        'Detect live GPS weather',
                                        style: AppTypography.bodyMd(
                                          scheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),

                      // Dynamic Search Body
                      BlocBuilder<LocationSearchBloc, LocationSearchState>(
                        builder: (context, state) {
                          return switch (state.status) {
                            LocationSearchStatus.initial => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Popular cities',
                                  style: AppTypography.titleMd(
                                    scheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gutterSm),
                                Wrap(
                                  spacing: AppSpacing.gutterXs,
                                  runSpacing: AppSpacing.gutterXs,
                                  children: _quickCities.map((city) {
                                    return ActionChip(
                                      label: Text(
                                        city,
                                        style: AppTypography.labelMd(
                                          scheme.onSurface,
                                        ),
                                      ),
                                      backgroundColor: cardColor,
                                      side: BorderSide(
                                        color: scheme.outlineVariant,
                                      ),
                                      shape: const StadiumBorder(),
                                      onPressed: () => _applyQuickSearch(city),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                            LocationSearchStatus.loading => const Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: AppSpacing.gutterXl,
                              ),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                            LocationSearchStatus.empty => Container(
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                              padding: const EdgeInsets.all(
                                AppSpacing.gutterXl,
                              ),
                              child: Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.location_searching_rounded,
                                    size: 36,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  Text(
                                    'No matching cities found',
                                    style: AppTypography.titleMd(
                                      scheme.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterXs),
                                  Text(
                                    'Check the spelling or try a nearby major city.',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodyMd(
                                      scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            LocationSearchStatus.failure => Container(
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                              padding: const EdgeInsets.all(
                                AppSpacing.gutterXl,
                              ),
                              child: Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.cloud_off_rounded,
                                    size: 32,
                                    color: scheme.error,
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  Text(
                                    state.failure?.message ??
                                        'Unable to search cities.',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodyMd(
                                      scheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterMd),
                                  FilledButton(
                                    onPressed: () => _bloc.add(
                                      SearchQueryChanged(_controller.text),
                                    ),
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                            LocationSearchStatus.success => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Suggestions',
                                  style: AppTypography.titleMd(
                                    scheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gutterSm),
                                Material(
                                  color: cardColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusLg,
                                    ),
                                    side: BorderSide(
                                      color: scheme.outlineVariant,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Column(
                                    children: <Widget>[
                                      for (var i = 0;
                                          i < state.results.length;
                                          i++) ...<Widget>[
                                        if (i > 0)
                                          Divider(
                                            color: scheme.outlineVariant,
                                            height: 1,
                                          ),
                                        _CitySuggestionTile(
                                          city: state.results[i],
                                          onTap: () => _selectCity(
                                            context,
                                            state.results[i],
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          };
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CitySuggestionTile extends StatelessWidget {
  const _CitySuggestionTile({
    required this.city,
    required this.onTap,
  });

  final CityLocation city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final title = city.adminRegion != null && city.adminRegion!.isNotEmpty
        ? '${city.name}, ${city.adminRegion}'
        : city.name;
    final coords =
        '${city.latitude.toStringAsFixed(2)}, ${city.longitude.toStringAsFixed(2)}';
    final subtitle = city.country != null && city.country!.isNotEmpty
        ? '${city.country} · $coords'
        : coords;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterLg,
          vertical: AppSpacing.gutterMd,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelLg(scheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyMd(scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Icon(
              Icons.add_circle_outline_rounded,
              color: scheme.primary,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
