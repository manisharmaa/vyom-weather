import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// UI model for a single slot in [HourlyForecastStrip].
class HourlySlotItem {
  /// Creates an [HourlySlotItem].
  const HourlySlotItem({
    required this.timeLabel,
    required this.icon,
    required this.temperatureLabel,
    this.isActive = false,
  });

  /// Display time (e.g. "Now", "22:00").
  final String timeLabel;

  /// Condition icon.
  final IconData icon;

  /// Temperature string (e.g. "22°").
  final String temperatureLabel;

  /// Whether this slot is the active current hour.
  final bool isActive;
}

/// Horizontal scrollable hourly forecast strip.
class HourlyForecastStrip extends StatelessWidget {
  /// Creates an [HourlyForecastStrip].
  const HourlyForecastStrip({
    required this.items,
    required this.onSeeTrendTap,
    required this.onSlotTap,
    super.key,
  });

  /// Hourly slots to display.
  final List<HourlySlotItem> items;

  /// Callback when "24-hour trend" is tapped.
  final VoidCallback onSeeTrendTap;

  /// Callback when an individual slot is tapped.
  final VoidCallback onSlotTap;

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
                'Hourly forecast',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMd(scheme.onSurface),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterSm),
            InkWell(
              onTap: onSeeTrendTap,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterXs,
                  vertical: 2,
                ),
                child: Text(
                  '24-hour trend',
                  style: AppTypography.labelMd(scheme.primary),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        SizedBox(
          height: 108,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) =>
                const SizedBox(width: AppSpacing.gutterSm),
            itemBuilder: (context, index) {
              final item = items[index];
              final bgColor = item.isActive
                  ? scheme.primary
                  : (isDark
                      ? scheme.surfaceContainer
                      : scheme.surfaceContainerLowest);
              final labelColor =
                  item.isActive ? scheme.onPrimary : scheme.onSurfaceVariant;
              final iconColor =
                  item.isActive ? scheme.onPrimary : scheme.secondary;
              final tempColor =
                  item.isActive ? scheme.onPrimary : scheme.onSurface;

              return Material(
                color: bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  side: item.isActive
                      ? BorderSide.none
                      : BorderSide(color: scheme.outlineVariant),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onSlotTap,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 68),
                    padding: const EdgeInsets.all(AppSpacing.gutterMd),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          item.timeLabel,
                          style: AppTypography.labelSm(labelColor),
                        ),
                        Icon(item.icon, size: 22, color: iconColor),
                        Text(
                          item.temperatureLabel,
                          style: AppTypography.titleMd(tempColor),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
