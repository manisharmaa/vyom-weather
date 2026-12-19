import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// UI model for a single row in [WeeklyPreviewCard].
class WeeklyPreviewItem {
  /// Creates a [WeeklyPreviewItem].
  const WeeklyPreviewItem({
    required this.dayLabel,
    required this.icon,
    required this.iconColor,
    required this.precipLabel,
    required this.tempRangeLabel,
    this.isToday = false,
    this.highlightPrecip = false,
  });

  /// Day label (e.g. "Today", "Fri").
  final String dayLabel;

  /// Condition icon.
  final IconData icon;

  /// Condition icon color.
  final Color iconColor;

  /// Precipitation probability string.
  final String precipLabel;

  /// Low / High temperature range string.
  final String tempRangeLabel;

  /// Whether this row represents today.
  final bool isToday;

  /// Whether to highlight precipitation probability in primary color.
  final bool highlightPrecip;
}

/// Compact 3-day preview card linking to the full 7-day forecast.
class WeeklyPreviewCard extends StatelessWidget {
  /// Creates a [WeeklyPreviewCard].
  const WeeklyPreviewCard({
    required this.items,
    required this.onFullWeekTap,
    super.key,
  });

  /// Daily preview rows.
  final List<WeeklyPreviewItem> items;

  /// Callback when "Full week" or any row is tapped.
  final VoidCallback onFullWeekTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Text(
                '7-day preview',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMd(scheme.onSurface),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterSm),
            InkWell(
              onTap: onFullWeekTap,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterXs,
                  vertical: 2,
                ),
                child: Text(
                  'Full week',
                  style: AppTypography.labelMd(scheme.primary),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Material(
          color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            side: BorderSide(color: scheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: <Widget>[
              for (var i = 0; i < items.length; i++) ...<Widget>[
                if (i > 0) Divider(color: scheme.outlineVariant, height: 1),
                InkWell(
                  onTap: onFullWeekTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterLg,
                      vertical: AppSpacing.gutterMd,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        SizedBox(
                          width: 64,
                          child: Text(
                            items[i].dayLabel,
                            style: items[i].isToday
                                ? AppTypography.labelLg(scheme.onSurface)
                                : AppTypography.bodyMd(scheme.onSurfaceVariant),
                          ),
                        ),
                        Icon(
                          items[i].icon,
                          size: 20,
                          color: items[i].iconColor,
                        ),
                        SizedBox(
                          width: 44,
                          child: Text(
                            items[i].precipLabel,
                            textAlign: TextAlign.right,
                            style: AppTypography.monoSm(
                              items[i].highlightPrecip
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Text(
                          items[i].tempRangeLabel,
                          style: AppTypography.monoMd(scheme.onSurface),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
