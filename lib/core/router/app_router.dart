import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/router/route_names.dart';
import 'package:viom/core/theme/app_typography.dart';
import 'package:viom/features/location_search/view/location_search_page.dart';
import 'package:viom/features/weather/view/weather_dashboard_page.dart';

/// Application router configuration using [GoRouter].
abstract final class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');

  /// Creates the configured [GoRouter] instance.
  static GoRouter createRouter({
    String initialLocation = RouteNames.homePath,
  }) {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: initialLocation,
      routes: <RouteBase>[
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return _VyomNavigationShell(navigationShell: navigationShell);
          },
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.homePath,
                  builder: (context, state) => const WeatherDashboardPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.forecastPath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Forecast',
                    subtitle: 'Hourly & 7-Day Forecast',
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.mapPath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Weather Map',
                    subtitle: 'Temperature, Rain & Wind Layers',
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.locationsPath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Locations',
                    subtitle: 'Saved & Pinned Cities',
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.settingsPath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Settings',
                    subtitle: 'Units & Preferences',
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: RouteNames.searchPath,
          builder: (context, state) => const LocationSearchPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: RouteNames.onboardingPath,
          builder: (context, state) => const _PhasePlaceholderPage(
            title: 'Location Onboarding',
            subtitle: 'Location Permission Primer',
          ),
        ),
      ],
    );
  }
}

class _VyomNavigationShell extends StatelessWidget {
  const _VyomNavigationShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final navBg =
        isDark ? scheme.surfaceContainerLow : scheme.surfaceContainerLowest;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: navBg,
          border: Border(
            top: BorderSide(color: scheme.outlineVariant),
          ),
        ),
        child: SafeArea(
          top: false,
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
              indicatorColor: Colors.transparent,
              height: 64,
              iconTheme: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return IconThemeData(
                  size: 22,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                );
              }),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return AppTypography.labelSm(
                  selected ? scheme.primary : scheme.onSurfaceVariant,
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) {
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
              destinations: const <NavigationDestination>[
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.schedule_outlined),
                  selectedIcon: Icon(Icons.schedule),
                  label: 'Forecast',
                ),
                NavigationDestination(
                  icon: Icon(Icons.map_outlined),
                  selectedIcon: Icon(Icons.map),
                  label: 'Map',
                ),
                NavigationDestination(
                  icon: Icon(Icons.location_on_outlined),
                  selectedIcon: Icon(Icons.location_on),
                  label: 'Locations',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhasePlaceholderPage extends StatelessWidget {
  const _PhasePlaceholderPage({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
