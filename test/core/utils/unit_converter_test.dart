import 'package:flutter_test/flutter_test.dart';
import 'package:viom/core/utils/date_time_formatter.dart';
import 'package:viom/core/utils/unit_converter.dart';
import 'package:viom/domain/entities/weather_settings.dart';

void main() {
  group('UnitConverter', () {
    test('formats temperatures in Celsius and Fahrenheit', () {
      expect(
        UnitConverter.formatTemperature(22.4, TemperatureUnit.celsius),
        '22°C',
      );
      expect(
        UnitConverter.formatTemperature(22, TemperatureUnit.fahrenheit),
        '72°F',
      );
      expect(
        UnitConverter.formatTemperature(
          22.4,
          TemperatureUnit.celsius,
          includeUnit: false,
        ),
        '22°',
      );
    });

    test('formats wind speed and cardinal direction', () {
      expect(UnitConverter.formatWindSpeed(14, WindSpeedUnit.kmh), '14 km/h');
      expect(UnitConverter.formatWindSpeed(16, WindSpeedUnit.mph), '10 mph');
      expect(UnitConverter.formatWindSpeed(18, WindSpeedUnit.ms), '5.0 m/s');

      expect(UnitConverter.windDirectionCardinal(0), 'N');
      expect(UnitConverter.windDirectionCardinal(315), 'NW');
      expect(UnitConverter.windDirectionCardinal(180), 'S');
    });

    test('formats pressure and UV index', () {
      expect(UnitConverter.formatPressure(1016, PressureUnit.hpa), '1016 hPa');
      expect(
        UnitConverter.formatPressure(1016, PressureUnit.inHg),
        '30.00 inHg',
      );
      expect(UnitConverter.formatUvIndex(5), '5 Mod');
      expect(UnitConverter.formatUvIndex(8), '8 V.High');
    });
  });

  group('DateTimeFormatter', () {
    test('formats relative age and day labels', () {
      final now = DateTime.utc(2026, 12, 19, 12, 30);
      expect(
        DateTimeFormatter.formatRelativeAge(
          now.subtract(const Duration(minutes: 25)),
          now,
        ),
        'Updated 25m ago',
      );
      expect(
        DateTimeFormatter.formatDayLabel(DateTime(2026, 12, 19), DateTime(2026, 12, 19)),
        'Today',
      );
    });
  });
}
