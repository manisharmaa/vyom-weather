// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeatherSettings _$WeatherSettingsFromJson(Map<String, dynamic> json) =>
    _WeatherSettings(
      temperatureUnit:
          $enumDecodeNullable(
            _$TemperatureUnitEnumMap,
            json['temperatureUnit'],
          ) ??
          TemperatureUnit.celsius,
      windSpeedUnit:
          $enumDecodeNullable(_$WindSpeedUnitEnumMap, json['windSpeedUnit']) ??
          WindSpeedUnit.kmh,
      pressureUnit:
          $enumDecodeNullable(_$PressureUnitEnumMap, json['pressureUnit']) ??
          PressureUnit.hpa,
      themeMode:
          $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
          AppThemeMode.system,
    );

Map<String, dynamic> _$WeatherSettingsToJson(_WeatherSettings instance) =>
    <String, dynamic>{
      'temperatureUnit': _$TemperatureUnitEnumMap[instance.temperatureUnit]!,
      'windSpeedUnit': _$WindSpeedUnitEnumMap[instance.windSpeedUnit]!,
      'pressureUnit': _$PressureUnitEnumMap[instance.pressureUnit]!,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
    };

const _$TemperatureUnitEnumMap = {
  TemperatureUnit.celsius: 'celsius',
  TemperatureUnit.fahrenheit: 'fahrenheit',
};

const _$WindSpeedUnitEnumMap = {
  WindSpeedUnit.kmh: 'kmh',
  WindSpeedUnit.mph: 'mph',
  WindSpeedUnit.ms: 'ms',
};

const _$PressureUnitEnumMap = {
  PressureUnit.hpa: 'hpa',
  PressureUnit.inHg: 'inHg',
};

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};
