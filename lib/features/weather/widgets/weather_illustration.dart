import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_colors.dart';
import 'package:viom/core/utils/wmo_weather_mapper.dart';

/// Custom atmospheric illustration adapting to [condition] and [isDay].
class WeatherIllustration extends StatelessWidget {
  /// Creates a [WeatherIllustration].
  const WeatherIllustration({
    super.key,
    this.size = 80,
    this.condition = WeatherCondition.partlyCloudy,
    this.isDay = true,
  });

  /// Square dimensions of the illustration.
  final double size;

  /// Current weather condition category.
  final WeatherCondition condition;

  /// Whether it is currently daytime at the location.
  final bool isDay;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _WeatherPainter(
          condition: condition,
          isDay: isDay,
          cloudFill:
              isDark ? scheme.surfaceContainerHighest : scheme.surfaceContainerLowest,
          cloudStroke: scheme.outlineVariant,
          accentPrimary: scheme.primary,
        ),
      ),
    );
  }
}

class _WeatherPainter extends CustomPainter {
  const _WeatherPainter({
    required this.condition,
    required this.isDay,
    required this.cloudFill,
    required this.cloudStroke,
    required this.accentPrimary,
  });

  final WeatherCondition condition;
  final bool isDay;
  final Color cloudFill;
  final Color cloudStroke;
  final Color accentPrimary;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 80;
    canvas.scale(scale, scale);

    final showCelestial = condition == WeatherCondition.clear ||
        condition == WeatherCondition.partlyCloudy ||
        condition == WeatherCondition.unknown;
    final showCloud = condition != WeatherCondition.clear;

    if (showCelestial) {
      final celestialCenter = condition == WeatherCondition.clear
          ? const Offset(40, 40)
          : const Offset(48, 28);
      final celestialColor =
          isDay ? AppColors.accent : accentPrimary.withValues(alpha: 0.85);

      canvas.drawCircle(
        celestialCenter,
        14,
        Paint()
          ..color = celestialColor.withValues(alpha: 0.9)
          ..style = PaintingStyle.fill,
      );

      final ringPaint = Paint()
        ..color = celestialColor.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;

      const radius = 20.0;
      const dashCount = 16;
      const dashAngle = (2 * math.pi) / dashCount;
      for (var i = 0; i < dashCount; i++) {
        canvas.drawArc(
          Rect.fromCircle(center: celestialCenter, radius: radius),
          i * dashAngle,
          dashAngle * 0.48,
          false,
          ringPaint,
        );
      }
    }

    if (showCloud) {
      final cloudPath = Path()
        ..moveTo(24, 56)
        ..lineTo(54, 56)
        ..cubicTo(60.075, 56, 65, 51.075, 65, 45)
        ..cubicTo(65, 39.29, 60.65, 34.59, 55.08, 34.05)
        ..cubicTo(53.36, 27.69, 47.55, 23, 40.65, 23)
        ..cubicTo(32.56, 23, 26, 29.56, 26, 37.65)
        ..cubicTo(26, 38.07, 26.02, 38.49, 26.05, 38.9)
        ..cubicTo(21.52, 39.77, 18, 43.76, 18, 48.55)
        ..cubicTo(18, 52.66, 20.69, 56, 24, 56)
        ..close();

      canvas
        ..drawPath(
          cloudPath,
          Paint()
            ..color = cloudFill
            ..style = PaintingStyle.fill,
        )
        ..drawPath(
          cloudPath,
          Paint()
            ..color = cloudStroke
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
    }

    if (condition == WeatherCondition.rain ||
        condition == WeatherCondition.drizzle ||
        condition == WeatherCondition.thunderstorm) {
      final dropPaint = Paint()
        ..color = accentPrimary
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round;

      for (final x in <double>[28, 39, 50]) {
        canvas.drawLine(Offset(x, 61), Offset(x - 2, 68), dropPaint);
      }
    } else if (condition == WeatherCondition.snow) {
      final snowPaint = Paint()
        ..color = accentPrimary
        ..style = PaintingStyle.fill;
      for (final offset in const <Offset>[
        Offset(28, 65),
        Offset(40, 67),
        Offset(51, 64),
      ]) {
        canvas.drawCircle(offset, 2.2, snowPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _WeatherPainter oldDelegate) =>
      oldDelegate.condition != condition ||
      oldDelegate.isDay != isDay ||
      oldDelegate.cloudFill != cloudFill ||
      oldDelegate.cloudStroke != cloudStroke ||
      oldDelegate.accentPrimary != accentPrimary;
}
