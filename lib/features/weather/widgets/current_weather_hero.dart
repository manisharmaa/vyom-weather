import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_spacing.dart';
import 'package:viom/core/theme/app_typography.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';
import 'package:viom/features/weather/widgets/weather_illustration.dart';

/// Atmospheric hero card displaying current temperature, condition, and summary.
class CurrentWeatherHero extends StatelessWidget {
  /// Creates a [CurrentWeatherHero].
  const CurrentWeatherHero({
    required this.timestampLabel,
    required this.temperatureLabel,
    required this.highLowLabel,
    required this.conditionLabel,
    required this.summaryText,
    required this.feelsLikeDewLabel,
    required this.onDetailsTap,
    this.condition = WeatherCondition.partlyCloudy,
    this.isDay = true,
    super.key,
  });

  /// Uppercase monospace timestamp (e.g. "THU, DEC 17 · UPDATED 21:30").
  final String timestampLabel;

  /// Primary temperature string (e.g. "22°C").
  final String temperatureLabel;

  /// High/low summary (e.g. "H: 26° · L: 11°").
  final String highLowLabel;

  /// Condition headline (e.g. "Clear & Mild").
  final String conditionLabel;

  /// Observational weather summary sentence.
  final String summaryText;

  /// Footer telemetry (e.g. "Feels like 21°C · Dew point 8°C").
  final String feelsLikeDewLabel;

  /// Callback when "Details →" is tapped.
  final VoidCallback onDetailsTap;

  /// Semantic weather condition for the illustration.
  final WeatherCondition condition;

  /// Whether it is currently daytime.
  final bool isDay;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final gradientColors = isDark
        ? <Color>[
            scheme.primaryContainer.withValues(alpha: 0.35),
            scheme.surfaceContainer,
            scheme.surfaceContainerLow,
          ]
        : <Color>[
            scheme.secondaryContainer.withValues(alpha: 0.6),
            scheme.surfaceContainerLowest,
            scheme.surfaceContainerLow,
          ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: scheme.outlineVariant),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.gutterXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      timestampLabel,
                      style: AppTypography.monoSm(
                        scheme.onSurfaceVariant,
                      ).copyWith(letterSpacing: 0.8),
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: AppSpacing.gutterSm,
                      children: <Widget>[
                        Text(
                          temperatureLabel,
                          style: AppTypography.displayLgMobile(scheme.onSurface),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            highLowLabel,
                            style: AppTypography.labelLg(
                              scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(
                      conditionLabel,
                      style: AppTypography.titleLg(scheme.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              WeatherIllustration(
                condition: condition,
                isDay: isDay,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Text(
            summaryText,
            style: AppTypography.bodyMd(scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Divider(color: scheme.outlineVariant, height: 1),
          const SizedBox(height: AppSpacing.gutterMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  feelsLikeDewLabel,
                  style: AppTypography.labelMd(scheme.onSurfaceVariant),
                ),
              ),
              InkWell(
                onTap: onDetailsTap,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterXs,
                    vertical: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        'Details',
                        style: AppTypography.labelLg(scheme.primary),
                      ),
                      const SizedBox(width: AppSpacing.gutterXs),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: scheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
