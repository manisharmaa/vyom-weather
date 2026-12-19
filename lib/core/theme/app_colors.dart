import 'package:flutter/material.dart';

/// Color tokens from the Vyom (Stitch) design system.
abstract final class AppColors {
  /// Solar Amber brand accent for sun, UV, and golden-hour highlights.
  static const Color accent = Color(0xFFD49B27);

  /// Semantic success indicator (e.g., Good AQI dot).
  static const Color success = Color(0xFF1E7B4E);

  /// Semantic warning indicator.
  static const Color warning = Color(0xFFB45309);

  // Light Palette
  /// Light primary color (Deep Nordic Cobalt).
  static const Color lightPrimary = Color(0xFF00326B);

  /// Light on-primary text/icon color.
  static const Color lightOnPrimary = Color(0xFFFFFFFF);

  /// Light primary container color.
  static const Color lightPrimaryContainer = Color(0xFF1B498A);

  /// Light on-primary-container color.
  static const Color lightOnPrimaryContainer = Color(0xFF96BAFF);

  /// Light secondary color (Cool Slate Blue).
  static const Color lightSecondary = Color(0xFF515F7A);

  /// Light on-secondary color.
  static const Color lightOnSecondary = Color(0xFFFFFFFF);

  /// Light secondary container color.
  static const Color lightSecondaryContainer = Color(0xFFCFDDFE);

  /// Light on-secondary-container color.
  static const Color lightOnSecondaryContainer = Color(0xFF53617D);

  /// Light tertiary color.
  static const Color lightTertiary = Color(0xFF462F00);

  /// Light on-tertiary color.
  static const Color lightOnTertiary = Color(0xFFFFFFFF);

  /// Light tertiary container color.
  static const Color lightTertiaryContainer = Color(0xFF634400);

  /// Light on-tertiary-container color.
  static const Color lightOnTertiaryContainer = Color(0xFFEBAF3B);

  /// Light error color.
  static const Color lightError = Color(0xFFBA1A1A);

  /// Light on-error color.
  static const Color lightOnError = Color(0xFFFFFFFF);

  /// Light error container color.
  static const Color lightErrorContainer = Color(0xFFFFDAD6);

  /// Light on-error-container color.
  static const Color lightOnErrorContainer = Color(0xFF93000A);

  /// Light surface background.
  static const Color lightSurface = Color(0xFFF9F9FF);

  /// Light lowest-elevation surface container.
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);

  /// Light low-elevation surface container.
  static const Color lightSurfaceContainerLow = Color(0xFFF3F3F9);

  /// Light default surface container.
  static const Color lightSurfaceContainer = Color(0xFFEEEDF3);

  /// Light high-elevation surface container.
  static const Color lightSurfaceContainerHigh = Color(0xFFE8E7EE);

  /// Light highest-elevation surface container.
  static const Color lightSurfaceContainerHighest = Color(0xFFE2E2E8);

  /// Light primary text/icon color on surface.
  static const Color lightOnSurface = Color(0xFF1A1C20);

  /// Light secondary text/icon color on surface.
  static const Color lightOnSurfaceVariant = Color(0xFF434750);

  /// Light outline color.
  static const Color lightOutline = Color(0xFF737781);

  /// Light subtle border/divider outline color.
  static const Color lightOutlineVariant = Color(0xFFC3C6D2);

  // Dark Palette
  /// Dark primary color.
  static const Color darkPrimary = Color(0xFFABC7FF);

  /// Dark on-primary color.
  static const Color darkOnPrimary = Color(0xFF002F66);

  /// Dark primary container color.
  static const Color darkPrimaryContainer = Color(0xFF1B498A);

  /// Dark on-primary-container color.
  static const Color darkOnPrimaryContainer = Color(0xFF96BAFF);

  /// Dark secondary color.
  static const Color darkSecondary = Color(0xFFB9C7E6);

  /// Dark on-secondary color.
  static const Color darkOnSecondary = Color(0xFF23304A);

  /// Dark secondary container color.
  static const Color darkSecondaryContainer = Color(0xFF3C4964);

  /// Dark on-secondary-container color.
  static const Color darkOnSecondaryContainer = Color(0xFFABB9D8);

  /// Dark tertiary color.
  static const Color darkTertiary = Color(0xFFFABC47);

  /// Dark on-tertiary color.
  static const Color darkOnTertiary = Color(0xFF422C00);

  /// Dark tertiary container color.
  static const Color darkTertiaryContainer = Color(0xFF634400);

  /// Dark on-tertiary-container color.
  static const Color darkOnTertiaryContainer = Color(0xFFEBAF3B);

  /// Dark error color.
  static const Color darkError = Color(0xFFFFB4AB);

  /// Dark on-error color.
  static const Color darkOnError = Color(0xFF690005);

  /// Dark error container color.
  static const Color darkErrorContainer = Color(0xFF93000A);

  /// Dark on-error-container color.
  static const Color darkOnErrorContainer = Color(0xFFFFDAD6);

  /// Dark surface background.
  static const Color darkSurface = Color(0xFF121318);

  /// Dark lowest-elevation surface container.
  static const Color darkSurfaceContainerLowest = Color(0xFF0C0E12);

  /// Dark low-elevation surface container.
  static const Color darkSurfaceContainerLow = Color(0xFF1A1C20);

  /// Dark default surface container.
  static const Color darkSurfaceContainer = Color(0xFF1E2024);

  /// Dark high-elevation surface container.
  static const Color darkSurfaceContainerHigh = Color(0xFF282A2F);

  /// Dark highest-elevation surface container.
  static const Color darkSurfaceContainerHighest = Color(0xFF333539);

  /// Dark primary text/icon color on surface.
  static const Color darkOnSurface = Color(0xFFE2E2E8);

  /// Dark secondary text/icon color on surface.
  static const Color darkOnSurfaceVariant = Color(0xFFC3C6D2);

  /// Dark outline color.
  static const Color darkOutline = Color(0xFF8D909B);

  /// Dark subtle border/divider outline color.
  static const Color darkOutlineVariant = Color(0xFF434750);

  /// Light [ColorScheme] aligned with Vyom Stitch tokens.
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: lightPrimary,
    onPrimary: lightOnPrimary,
    primaryContainer: lightPrimaryContainer,
    onPrimaryContainer: lightOnPrimaryContainer,
    secondary: lightSecondary,
    onSecondary: lightOnSecondary,
    secondaryContainer: lightSecondaryContainer,
    onSecondaryContainer: lightOnSecondaryContainer,
    tertiary: lightTertiary,
    onTertiary: lightOnTertiary,
    tertiaryContainer: lightTertiaryContainer,
    onTertiaryContainer: lightOnTertiaryContainer,
    error: lightError,
    onError: lightOnError,
    errorContainer: lightErrorContainer,
    onErrorContainer: lightOnErrorContainer,
    surface: lightSurface,
    onSurface: lightOnSurface,
    surfaceContainerLowest: lightSurfaceContainerLowest,
    surfaceContainerLow: lightSurfaceContainerLow,
    surfaceContainer: lightSurfaceContainer,
    surfaceContainerHigh: lightSurfaceContainerHigh,
    surfaceContainerHighest: lightSurfaceContainerHighest,
    onSurfaceVariant: lightOnSurfaceVariant,
    outline: lightOutline,
    outlineVariant: lightOutlineVariant,
  );

  /// Dark [ColorScheme] aligned with Vyom Stitch tokens.
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: darkPrimary,
    onPrimary: darkOnPrimary,
    primaryContainer: darkPrimaryContainer,
    onPrimaryContainer: darkOnPrimaryContainer,
    secondary: darkSecondary,
    onSecondary: darkOnSecondary,
    secondaryContainer: darkSecondaryContainer,
    onSecondaryContainer: darkOnSecondaryContainer,
    tertiary: darkTertiary,
    onTertiary: darkOnTertiary,
    tertiaryContainer: darkTertiaryContainer,
    onTertiaryContainer: darkOnTertiaryContainer,
    error: darkError,
    onError: darkOnError,
    errorContainer: darkErrorContainer,
    onErrorContainer: darkOnErrorContainer,
    surface: darkSurface,
    onSurface: darkOnSurface,
    surfaceContainerLowest: darkSurfaceContainerLowest,
    surfaceContainerLow: darkSurfaceContainerLow,
    surfaceContainer: darkSurfaceContainer,
    surfaceContainerHigh: darkSurfaceContainerHigh,
    surfaceContainerHighest: darkSurfaceContainerHighest,
    onSurfaceVariant: darkOnSurfaceVariant,
    outline: darkOutline,
    outlineVariant: darkOutlineVariant,
  );
}
