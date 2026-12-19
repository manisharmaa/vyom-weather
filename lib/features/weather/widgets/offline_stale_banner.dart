import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_colors.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// Non-intrusive banner displayed when viewing cached offline weather data.
class OfflineStaleBanner extends StatelessWidget {
  /// Creates an [OfflineStaleBanner].
  const OfflineStaleBanner({
    required this.ageLabel,
    required this.onRetry,
    super.key,
  });

  /// Relative age label (e.g., "Updated 25m ago").
  final String ageLabel;

  /// Callback when the user taps Retry.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: AppColors.warning.withValues(alpha: 0.35),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterSm,
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.cloud_off_rounded,
            size: 18,
            color: AppColors.warning,
          ),
          const SizedBox(width: AppSpacing.gutterSm),
          Expanded(
            child: Text(
              'Offline · $ageLabel',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelMd(scheme.onSurface),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterSm,
              ),
            ),
            child: Text(
              'Retry',
              style: AppTypography.labelMd(scheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}
