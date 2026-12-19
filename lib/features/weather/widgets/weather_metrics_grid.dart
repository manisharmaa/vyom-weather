import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_colors.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';

/// UI model for the 2x3 conditions grid + sunrise/sunset card.
class WeatherConditionsData {
  /// Creates a [WeatherConditionsData].
  const WeatherConditionsData({
    required this.humidityValue,
    required this.humiditySubtitle,
    required this.windValue,
    required this.windSubtitle,
    required this.uvValue,
    required this.aqiLabel,
    required this.uvSubtitle,
    required this.visibilityValue,
    required this.visibilitySubtitle,
    required this.pressureValue,
    required this.pressureSubtitle,
    required this.dewPointValue,
    required this.dewPointSubtitle,
    required this.sunriseTime,
    required this.sunsetTime,
  });

  /// Humidity metric value (e.g. "42%").
  final String humidityValue;

  /// Humidity subtitle.
  final String humiditySubtitle;

  /// Wind metric value (e.g. "14 km/h").
  final String windValue;

  /// Wind subtitle.
  final String windSubtitle;

  /// UV index value (e.g. "5 Mod").
  final String uvValue;

  /// AQI badge label (e.g. "AQI 28").
  final String aqiLabel;

  /// UV & air quality subtitle.
  final String uvSubtitle;

  /// Visibility metric value (e.g. "10 km").
  final String visibilityValue;

  /// Visibility subtitle.
  final String visibilitySubtitle;

  /// Atmospheric pressure value (e.g. "1016 hPa").
  final String pressureValue;

  /// Pressure subtitle.
  final String pressureSubtitle;

  /// Dew point value (e.g. "8°C").
  final String dewPointValue;

  /// Dew point subtitle.
  final String dewPointSubtitle;

  /// Formatted sunrise time.
  final String sunriseTime;

  /// Formatted sunset time.
  final String sunsetTime;
}

/// 2x3 atmospheric conditions grid plus sunrise/sunset summary card.
class WeatherMetricsGrid extends StatelessWidget {
  /// Creates a [WeatherMetricsGrid].
  const WeatherMetricsGrid({required this.data, super.key});

  /// Condition metrics to display.
  final WeatherConditionsData data;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Conditions',
          style: AppTypography.titleMd(scheme.onSurface),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Row(
          children: <Widget>[
            Expanded(
              child: _MetricCard(
                label: 'HUMIDITY',
                icon: Icons.opacity_rounded,
                iconColor: scheme.primary,
                value: data.humidityValue,
                subtitle: data.humiditySubtitle,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: _MetricCard(
                label: 'WIND',
                icon: Icons.air_rounded,
                iconColor: scheme.primary,
                value: data.windValue,
                subtitle: data.windSubtitle,
                useMonoSubtitle: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Row(
          children: <Widget>[
            Expanded(
              child: _UvAqiCard(
                uvValue: data.uvValue,
                aqiLabel: data.aqiLabel,
                subtitle: data.uvSubtitle,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: _MetricCard(
                label: 'VISIBILITY',
                icon: Icons.visibility_outlined,
                iconColor: scheme.secondary,
                value: data.visibilityValue,
                subtitle: data.visibilitySubtitle,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Row(
          children: <Widget>[
            Expanded(
              child: _MetricCard(
                label: 'PRESSURE',
                icon: Icons.speed_rounded,
                iconColor: scheme.primary,
                value: data.pressureValue,
                subtitle: data.pressureSubtitle,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: _MetricCard(
                label: 'DEW POINT',
                icon: Icons.water_drop_outlined,
                iconColor: scheme.secondary,
                value: data.dewPointValue,
                subtitle: data.dewPointSubtitle,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        _SunriseSunsetCard(
          sunriseTime: data.sunriseTime,
          sunsetTime: data.sunsetTime,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.subtitle,
    this.useMonoSubtitle = false,
  });

  final String label;
  final IconData icon;
  final Color iconColor;
  final String value;
  final String subtitle;
  final bool useMonoSubtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelSm(
                    scheme.onSurfaceVariant,
                  ).copyWith(letterSpacing: 0.8),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              Icon(icon, size: 18, color: iconColor),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            value,
            style: AppTypography.headlineMd(scheme.onSurface),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: useMonoSubtitle
                ? AppTypography.monoSm(scheme.onSurfaceVariant)
                : AppTypography.labelMd(scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _UvAqiCard extends StatelessWidget {
  const _UvAqiCard({
    required this.uvValue,
    required this.aqiLabel,
    required this.subtitle,
  });

  final String uvValue;
  final String aqiLabel;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  'UV INDEX',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelSm(
                    scheme.onSurfaceVariant,
                  ).copyWith(letterSpacing: 0.8),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              const Icon(
                Icons.wb_sunny_outlined,
                size: 18,
                color: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.gutterXs,
            runSpacing: AppSpacing.gutterXs,
            children: <Widget>[
              Text(
                uvValue,
                style: AppTypography.headlineMd(scheme.onSurface),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterSm,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? scheme.surfaceContainerHighest.withValues(alpha: 0.65)
                      : scheme.surfaceContainerLowest.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: scheme.outlineVariant.withValues(alpha: 0.8),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: AppColors.success.withValues(alpha: 0.25),
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      aqiLabel,
                      style: AppTypography.monoSm(scheme.onSurface),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelMd(scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _SunriseSunsetCard extends StatelessWidget {
  const _SunriseSunsetCard({
    required this.sunriseTime,
    required this.sunsetTime,
  });

  final String sunriseTime;
  final String sunsetTime;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.wb_twilight_rounded,
                  size: 22,
                  color: AppColors.accent,
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Sunrise',
                        style: AppTypography.labelMd(scheme.onSurfaceVariant),
                      ),
                      Text(
                        sunriseTime,
                        style: AppTypography.monoMd(scheme.onSurface),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 32,
            color: scheme.outlineVariant,
          ),
          const SizedBox(width: AppSpacing.gutterLg),
          Expanded(
            child: Row(
              children: <Widget>[
                Icon(
                  Icons.bedtime_outlined,
                  size: 22,
                  color: scheme.primary,
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Sunset',
                        style: AppTypography.labelMd(scheme.onSurfaceVariant),
                      ),
                      Text(
                        sunsetTime,
                        style: AppTypography.monoMd(scheme.onSurface),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
