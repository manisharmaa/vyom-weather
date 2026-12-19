import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_colors.dart';
import 'package:viom/core/theme/app_typography.dart';

/// Builds light and dark [ThemeData] for Viom using Stitch design tokens.
abstract final class AppTheme {
  /// Light theme.
  static ThemeData get light => _buildTheme(AppColors.lightColorScheme);

  /// Dark theme.
  static ThemeData get dark => _buildTheme(AppColors.darkColorScheme);

  static ThemeData _buildTheme(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: AppTypography.textTheme(scheme),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}

/// Lightweight controller for toggling light/dark theme before SettingsCubit
/// is wired up.
class AppThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  /// Current active [ThemeMode].
  ThemeMode get themeMode => _themeMode;

  /// Toggles between light and dark themes.
  void toggle() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
