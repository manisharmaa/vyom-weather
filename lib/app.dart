import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/di/service_locator.dart';
import 'package:viom/core/router/app_router.dart';
import 'package:viom/core/theme/app_theme.dart';
import 'package:viom/domain/entities/weather_settings.dart';
import 'package:viom/domain/repositories/location_repository.dart';
import 'package:viom/domain/repositories/settings_repository.dart';
import 'package:viom/domain/repositories/weather_repository.dart';
import 'package:viom/features/settings/cubit/settings_cubit.dart';
import 'package:viom/features/settings/cubit/settings_state.dart';
import 'package:viom/features/weather/bloc/weather_bloc.dart';
import 'package:viom/features/weather/bloc/weather_event.dart';

/// Root widget for the Viom weather application.
class ViomApp extends StatefulWidget {
  /// Creates a [ViomApp].
  const ViomApp({
    super.key,
    this.router,
    this.weatherBloc,
    this.settingsCubit,
  });

  /// Optional [GoRouter] override (useful in tests).
  final GoRouter? router;

  /// Optional [WeatherBloc] override (useful in tests).
  final WeatherBloc? weatherBloc;

  /// Optional [SettingsCubit] override (useful in tests).
  final SettingsCubit? settingsCubit;

  @override
  State<ViomApp> createState() => _ViomAppState();
}

class _ViomAppState extends State<ViomApp> {
  late final GoRouter _router = widget.router ?? AppRouter.createRouter();

  @override
  void dispose() {
    if (widget.router == null) {
      _router.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        if (widget.settingsCubit != null)
          BlocProvider<SettingsCubit>.value(value: widget.settingsCubit!)
        else
          BlocProvider<SettingsCubit>(
            create: (_) {
              final cubit = SettingsCubit(
                settingsRepository: sl<SettingsRepository>(),
              );
              unawaited(cubit.loadSettings());
              return cubit;
            },
          ),
        if (widget.weatherBloc != null)
          BlocProvider<WeatherBloc>.value(value: widget.weatherBloc!)
        else
          BlocProvider<WeatherBloc>(
            create: (_) => WeatherBloc(
              weatherRepository: sl<WeatherRepository>(),
              locationRepository: sl<LocationRepository>(),
            )..add(const WeatherStarted()),
          ),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        buildWhen: (previous, current) =>
            previous.settings.themeMode != current.settings.themeMode,
        builder: (context, settingsState) {
          final themeMode = switch (settingsState.settings.themeMode) {
            AppThemeMode.system => ThemeMode.system,
            AppThemeMode.light => ThemeMode.light,
            AppThemeMode.dark => ThemeMode.dark,
          };

          return MaterialApp.router(
            title: 'Viom',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
