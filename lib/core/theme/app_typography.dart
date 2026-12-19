import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography scale from the Vyom (Stitch) design system.
///
/// Uses **Chivo** for hero/headline numerals, **Outfit** for UI copy, and
/// **Geist Mono** for tabular timestamps and telemetry.
abstract final class AppTypography {
  /// Hero mobile display style (32px Chivo Bold).
  static TextStyle displayLgMobile(Color color) => GoogleFonts.chivo(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 36 / 32,
    letterSpacing: -0.5,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Medium headline style (20px Chivo SemiBold).
  static TextStyle headlineMd(Color color) => GoogleFonts.chivo(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    letterSpacing: -0.2,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Large title style (18px Outfit SemiBold).
  static TextStyle titleLg(Color color) => GoogleFonts.outfit(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    color: color,
  );

  /// Medium title style (16px Outfit SemiBold).
  static TextStyle titleMd(Color color) => GoogleFonts.outfit(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Medium body style (14px Outfit Regular).
  static TextStyle bodyMd(Color color) => GoogleFonts.outfit(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: color,
  );

  /// Large label style (14px Outfit Medium).
  static TextStyle labelLg(Color color) => GoogleFonts.outfit(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 18 / 14,
    letterSpacing: 0.1,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Medium label style (12px Outfit Medium).
  static TextStyle labelMd(Color color) => GoogleFonts.outfit(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.2,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Small label style (12px Outfit Medium).
  static TextStyle labelSm(Color color) => GoogleFonts.outfit(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 14 / 12,
    letterSpacing: 0.3,
    color: color,
  );

  /// Medium monospace telemetry style (13px Geist Mono Medium).
  static TextStyle monoMd(Color color) => GoogleFonts.geistMono(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Small monospace telemetry style (12px Geist Mono Medium).
  static TextStyle monoSm(Color color) => GoogleFonts.geistMono(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 14 / 12,
    letterSpacing: 0.2,
    color: color,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );

  /// Builds a Material [TextTheme] backed by Outfit and Chivo.
  static TextTheme textTheme(ColorScheme scheme) {
    final base = GoogleFonts.outfitTextTheme();
    return base.copyWith(
      displaySmall: displayLgMobile(scheme.onSurface),
      headlineMedium: headlineMd(scheme.onSurface),
      titleLarge: titleLg(scheme.onSurface),
      titleMedium: titleMd(scheme.onSurface),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: scheme.onSurface,
      ),
      bodyMedium: bodyMd(scheme.onSurfaceVariant),
      labelLarge: labelLg(scheme.onSurface),
      labelMedium: labelMd(scheme.onSurfaceVariant),
      labelSmall: labelSm(scheme.onSurfaceVariant),
    );
  }
}
