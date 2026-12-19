import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/router/route_names.dart';

/// Application router configuration using [GoRouter].
///
/// Phase 2 registers the full route skeleton aligned with the Viom Stitch
/// navigation architecture (5 primary shell destinations + search/onboarding)
/// with placeholder screens to be replaced during Phase 5.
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
            return _ScaffoldShellPlaceholder(navigationShell: navigationShell);
          },
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.homePath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Home',
                    subtitle: 'Current Weather Dashboard (Phase 5 UI)',
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: RouteNames.forecastPath,
                  builder: (context, state) => const _PhasePlaceholderPage(
                    title: 'Viom — Forecast',
                    subtitle: 'Hourly & 7-Day Forecast (Phase 5 UI)',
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
                    subtitle: 'Temperature, Rain & Wind Layers (Phase 5 UI)',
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
                    subtitle: 'Saved & Pinned Cities (Phase 5 UI)',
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
                    subtitle: 'Units & Preferences (Phase 5 UI)',
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: RouteNames.searchPath,
          builder: (context, state) => const _PhasePlaceholderPage(
            title: 'City Search',
            subtitle: 'Debounced Location Search (Phase 5 UI)',
          ),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: RouteNames.onboardingPath,
          builder: (context, state) => const _PhasePlaceholderPage(
            title: 'Location Onboarding',
            subtitle: 'Location Permission Primer (Phase 5 UI)',
          ),
        ),
      ],
    );
  }
}

class _ScaffoldShellPlaceholder extends StatelessWidget {
  const _ScaffoldShellPlaceholder({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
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
