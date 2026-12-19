import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// Top header bar for the Home weather screen.
class HomeTopHeader extends StatelessWidget {
  /// Creates a [HomeTopHeader].
  const HomeTopHeader({
    required this.locationLabel,
    required this.onLocationTap,
    required this.onThemeToggle,
    required this.onSearchTap,
    this.isCurrentLocation = false,
    this.onGpsTap,
    super.key,
  });

  /// Active city label (e.g. "Jaipur, India").
  final String locationLabel;

  /// Whether the active location is GPS-based.
  final bool isCurrentLocation;

  /// Optional callback when the GPS quick-locate button is tapped.
  final VoidCallback? onGpsTap;

  /// Callback when the city selector pill is tapped.
  final VoidCallback onLocationTap;

  /// Callback when the theme toggle icon button is tapped.
  final VoidCallback onThemeToggle;

  /// Callback when the search icon button is tapped.
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pillColor =
        isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.gutterLg,
        AppSpacing.pageMargin,
        AppSpacing.gutterMd,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Flexible(
            child: Material(
              color: pillColor,
              shape: StadiumBorder(
                side: BorderSide(color: scheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onLocationTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterMd,
                    vertical: AppSpacing.gutterSm,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        isCurrentLocation
                            ? Icons.near_me_rounded
                            : Icons.location_on_outlined,
                        size: 16,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.gutterXs),
                      Flexible(
                        child: Text(
                          locationLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelLg(scheme.onSurface),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterXs),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.gutterSm),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (onGpsTap != null) ...<Widget>[
                _CircularHeaderButton(
                  icon: Icons.my_location_rounded,
                  tooltip: 'Use current GPS location',
                  onTap: onGpsTap!,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
              ],
              _CircularHeaderButton(
                icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                tooltip: 'Toggle light or dark theme',
                onTap: onThemeToggle,
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              _CircularHeaderButton(
                icon: Icons.search_rounded,
                tooltip: 'Search locations',
                onTap: onSearchTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircularHeaderButton extends StatelessWidget {
  const _CircularHeaderButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        shape: CircleBorder(
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(
              icon,
              size: 20,
              color: scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
