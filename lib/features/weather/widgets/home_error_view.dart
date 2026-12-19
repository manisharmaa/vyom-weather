import 'package:flutter/material.dart';
import 'package:viom/core/error/app_failure.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// Stitch-styled error and location-permission recovery card for the Home screen.
class HomeErrorView extends StatelessWidget {
  /// Creates a [HomeErrorView].
  const HomeErrorView({
    required this.failure,
    required this.onRetry,
    required this.onSearchCity,
    required this.onUseFallbackCity,
    this.onOpenSettings,
    super.key,
  });

  /// Typed failure describing what went wrong.
  final AppFailure failure;

  /// Callback to retry the failed weather/location operation.
  final VoidCallback onRetry;

  /// Callback to navigate to city search.
  final VoidCallback onSearchCity;

  /// Callback to load a default fallback city (e.g., Jaipur) immediately.
  final VoidCallback onUseFallbackCity;

  /// Optional callback to open OS settings for permission/GPS issues.
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLocationIssue = failure is LocationServiceDisabledFailure ||
        failure is PermissionDeniedFailure;
    final showSettingsButton = failure is LocationServiceDisabledFailure ||
        (failure is PermissionDeniedFailure &&
            (failure as PermissionDeniedFailure).isPermanent);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: scheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(AppSpacing.gutterXl),
      child: Column(
        children: <Widget>[
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: scheme.errorContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isLocationIssue
                  ? Icons.location_off_outlined
                  : Icons.cloud_off_rounded,
              size: 28,
              color: scheme.onErrorContainer,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Text(
            isLocationIssue
                ? 'Location unavailable'
                : 'Unable to load weather',
            textAlign: TextAlign.center,
            style: AppTypography.headlineMd(scheme.onSurface),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            failure.message,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd(scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.gutterXl),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.gutterSm,
            runSpacing: AppSpacing.gutterSm,
            children: <Widget>[
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
              OutlinedButton.icon(
                onPressed: onSearchCity,
                icon: const Icon(Icons.search_rounded, size: 18),
                label: const Text('Search city'),
              ),
              if (showSettingsButton && onOpenSettings != null)
                OutlinedButton.icon(
                  onPressed: onOpenSettings,
                  icon: const Icon(Icons.settings_outlined, size: 18),
                  label: Text(
                    failure is LocationServiceDisabledFailure
                        ? 'Enable location'
                        : 'Open settings',
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          TextButton(
            onPressed: onUseFallbackCity,
            child: Text(
              'Load Jaipur, India instead',
              style: AppTypography.labelMd(scheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}
