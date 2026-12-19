import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/router/route_names.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/utils/date_time_formatter.dart';
import 'package:viom/core/utils/unit_converter.dart';
import 'package:viom/domain/entities/city_location.dart';
import 'package:viom/domain/entities/hourly_forecast.dart';
import 'package:viom/domain/entities/weather_forecast.dart';
import 'package:viom/domain/entities/weather_settings.dart';
import 'package:viom/features/settings/cubit/settings_cubit.dart';
import 'package:viom/features/weather/bloc/weather_bloc.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';
import 'package:viom/features/weather/bloc/weather_state.dart';
import 'package:viom/features/weather/widgets/current_weather_hero.dart';
import 'package:viom/features/weather/widgets/home_error_view.dart';
import 'package:viom/features/weather/widgets/home_loading_skeleton.dart';
import 'package:viom/features/weather/widgets/home_top_header.dart';
import 'package:viom/features/weather/widgets/hourly_forecast_strip.dart';
import 'package:viom/features/weather/widgets/offline_stale_banner.dart';
import 'package:viom/features/weather/widgets/weather_metrics_grid.dart';
import 'package:viom/features/weather/widgets/weekly_preview_card.dart';

/// Home / Current Weather dashboard screen powered by [WeatherBloc] and
/// [SettingsCubit].
class WeatherDashboardPage extends StatelessWidget {
  /// Creates a [WeatherDashboardPage].
  const WeatherDashboardPage({super.key});

  static const CityLocation _fallbackCity = CityLocation(
    id: '1269515',
    name: 'Jaipur',
    latitude: 26.9124,
    longitude: 75.7873,
    country: 'India',
    adminRegion: 'Rajasthan',
    timezone: 'Asia/Kolkata',
  );

  @override
  Widget build(BuildContext context) {
    final settings = context.select<SettingsCubit, WeatherSettings>(
      (c) => c.state.settings,
    );

    return BlocListener<WeatherBloc, WeatherState>(
      listenWhen: (previous, current) =>
          current.status == WeatherStatus.failure &&
          current.forecast != null &&
          current.failure != null &&
          previous.failure != current.failure,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.failure!.message),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              final city = state.city;
              final locationLabel = switch (city) {
                null => 'Select location',
                CityLocation(:final name, country: final c?)
                    when c.isNotEmpty =>
                  '$name, $c',
                CityLocation(:final name) => name,
              };

              return RefreshIndicator(
                onRefresh: () async {
                  final bloc = context.read<WeatherBloc>()
                    ..add(const WeatherRefreshed());
                  await bloc.stream.firstWhere(
                    (s) => s.status != WeatherStatus.refreshing,
                  );
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      HomeTopHeader(
                        locationLabel: locationLabel,
                        isCurrentLocation: city?.isCurrentLocation ?? false,
                        onLocationTap: () =>
                            context.go(RouteNames.locationsPath),
                        onGpsTap: () => context.read<WeatherBloc>().add(
                              const WeatherCurrentLocationRequested(),
                            ),
                        onThemeToggle: () =>
                            context.read<SettingsCubit>().toggleThemeMode(
                                  platformBrightness:
                                      MediaQuery.platformBrightnessOf(context),
                                ),
                        onSearchTap: () => context.push(RouteNames.searchPath),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.pageMargin,
                          AppSpacing.gutterSm,
                          AppSpacing.pageMargin,
                          AppSpacing.gutterXl,
                        ),
                        child: _buildBody(context, state, settings),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WeatherState state,
    WeatherSettings settings,
  ) {
    final forecast = state.forecast;

    if (forecast == null &&
        (state.status == WeatherStatus.initial ||
            state.status == WeatherStatus.loading)) {
      return const HomeLoadingSkeleton();
    }

    if (forecast == null && state.status == WeatherStatus.failure) {
      final failure = state.failure ?? const UnknownFailure();
      return HomeErrorView(
        failure: failure,
        onRetry: () =>
            context.read<WeatherBloc>().add(const WeatherStarted()),
        onSearchCity: () => context.push(RouteNames.searchPath),
        onUseFallbackCity: () => context.read<WeatherBloc>().add(
              const WeatherCitySelected(_fallbackCity),
            ),
        onOpenSettings: () {
          final bloc = context.read<WeatherBloc>();
          if (failure is LocationServiceDisabledFailure) {
            unawaited(bloc.openLocationSettings());
          } else {
            unawaited(bloc.openAppSettings());
          }
        },
      );
    }

    if (forecast == null) {
      return const HomeLoadingSkeleton();
    }

    final scheme = Theme.of(context).colorScheme;
    final cityName = state.city?.name ?? 'your area';
    final current = forecast.current;
    final today = forecast.daily.isNotEmpty ? forecast.daily.first : null;
    final dewPointC = UnitConverter.calculateDewPointC(
      current.temperatureC,
      current.humidityPercent,
    );

    final highLowLabel = today != null
        ? 'H: ${UnitConverter.formatTemperature(today.maxTemperatureC, settings.temperatureUnit, includeUnit: false)} · '
            'L: ${UnitConverter.formatTemperature(today.minTemperatureC, settings.temperatureUnit, includeUnit: false)}'
        : '';

    final hourlyItems = _buildHourlyItems(forecast.hourly, settings);
    final weeklyItems = _buildWeeklyItems(forecast, settings, scheme);

    final conditionsData = WeatherConditionsData(
      humidityValue: '${current.humidityPercent}%',
      humiditySubtitle: UnitConverter.humiditySubtitle(current.humidityPercent),
      windValue: UnitConverter.formatWindSpeed(
        current.windSpeedKmh,
        settings.windSpeedUnit,
      ),
      windSubtitle:
          '${UnitConverter.windDirectionCardinal(current.windDirectionDegrees)}'
          ' · ${today != null ? 'Max ${UnitConverter.formatWindSpeed(today.windSpeedMaxKmh, settings.windSpeedUnit)}' : 'Steady'}',
      uvValue: UnitConverter.formatUvIndex(
        current.uvIndex ?? today?.uvIndexMax ?? 0,
      ),
      aqiLabel: forecast.airQuality != null
          ? 'AQI ${forecast.airQuality!.usAqi}'
          : 'AQI --',
      uvSubtitle: forecast.airQuality != null
          ? 'Air ${forecast.airQuality!.category}'
          : 'Air quality unavailable',
      visibilityValue: UnitConverter.formatVisibility(current.visibilityMeters),
      visibilitySubtitle: current.cloudCoverPercent < 30
          ? 'Clear horizon'
          : '${current.cloudCoverPercent}% cloud cover',
      pressureValue: UnitConverter.formatPressure(
        current.pressureHpa,
        settings.pressureUnit,
      ),
      pressureSubtitle: UnitConverter.pressureSubtitle(current.pressureHpa),
      dewPointValue: UnitConverter.formatTemperature(
        dewPointC,
        settings.temperatureUnit,
      ),
      dewPointSubtitle: UnitConverter.dewPointSubtitle(dewPointC),
      sunriseTime:
          today != null ? DateTimeFormatter.formatTime24(today.sunrise) : '--:--',
      sunsetTime:
          today != null ? DateTimeFormatter.formatTime24(today.sunset) : '--:--',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (state.isFromCache) ...<Widget>[
          OfflineStaleBanner(
            ageLabel: DateTimeFormatter.formatRelativeAge(
              forecast.fetchedAt,
              DateTime.now().toUtc(),
            ),
            onRetry: () =>
                context.read<WeatherBloc>().add(const WeatherRefreshed()),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
        ],
        CurrentWeatherHero(
          timestampLabel: DateTimeFormatter.formatHeroTimestamp(
            forecast.fetchedAt,
          ),
          temperatureLabel: UnitConverter.formatTemperature(
            current.temperatureC,
            settings.temperatureUnit,
          ),
          highLowLabel: highLowLabel,
          conditionLabel: current.conditionLabel,
          summaryText: UnitConverter.buildWeatherSummary(
            forecast,
            cityName,
            settings.windSpeedUnit,
          ),
          feelsLikeDewLabel:
              'Feels like ${UnitConverter.formatTemperature(current.apparentTemperatureC, settings.temperatureUnit)}'
              ' · Dew point ${UnitConverter.formatTemperature(dewPointC, settings.temperatureUnit)}',
          condition: current.condition,
          isDay: current.isDay,
          onDetailsTap: () => context.go(RouteNames.forecastPath),
        ),
        const SizedBox(height: AppSpacing.gutterXl),
        HourlyForecastStrip(
          items: hourlyItems,
          onSeeTrendTap: () => context.go(RouteNames.forecastPath),
          onSlotTap: () => context.go(RouteNames.forecastPath),
        ),
        const SizedBox(height: AppSpacing.gutterXl),
        WeatherMetricsGrid(data: conditionsData),
        const SizedBox(height: AppSpacing.gutterXl),
        WeeklyPreviewCard(
          items: weeklyItems,
          onFullWeekTap: () => context.go(RouteNames.forecastPath),
        ),
      ],
    );
  }

  List<HourlySlotItem> _buildHourlyItems(
    List<HourlyForecast> hourly,
    WeatherSettings settings,
  ) {
    final cutoff = DateTime.now().subtract(const Duration(minutes: 59));
    var upcoming = hourly.where((h) => !h.time.isBefore(cutoff)).take(24).toList();
    if (upcoming.isEmpty) {
      upcoming = hourly.take(24).toList();
    }

    return List<HourlySlotItem>.generate(upcoming.length, (index) {
      final item = upcoming[index];
      return HourlySlotItem(
        timeLabel:
            index == 0 ? 'Now' : DateTimeFormatter.formatTime24(item.time),
        icon: UnitConverter.iconForKey(item.iconKey),
        temperatureLabel: UnitConverter.formatTemperature(
          item.temperatureC,
          settings.temperatureUnit,
          includeUnit: false,
        ),
        isActive: index == 0,
      );
    });
  }

  List<WeeklyPreviewItem> _buildWeeklyItems(
    WeatherForecast forecast,
    WeatherSettings settings,
    ColorScheme scheme,
  ) {
    final days = forecast.daily.take(3).toList();
    final reference = forecast.current.observedAt;

    return List<WeeklyPreviewItem>.generate(days.length, (index) {
      final day = days[index];
      final precip = day.precipitationProbabilityMax;
      final minLabel = UnitConverter.formatTemperature(
        day.minTemperatureC,
        settings.temperatureUnit,
        includeUnit: false,
      );
      final maxLabel = UnitConverter.formatTemperature(
        day.maxTemperatureC,
        settings.temperatureUnit,
        includeUnit: false,
      );

      return WeeklyPreviewItem(
        dayLabel: DateTimeFormatter.formatDayLabel(day.date, reference),
        icon: UnitConverter.iconForKey(day.iconKey),
        iconColor: UnitConverter.colorForCondition(day.condition, scheme),
        precipLabel: '$precip%',
        tempRangeLabel: '$minLabel / $maxLabel',
        isToday: index == 0,
        highlightPrecip: precip >= 20,
      );
    });
  }
}
