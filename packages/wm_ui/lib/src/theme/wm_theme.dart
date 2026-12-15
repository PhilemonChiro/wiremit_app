import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Builds Material ThemeData from the Wiremit tokens.
/// The app only ever calls WmTheme.light() / WmTheme.dark().
abstract final class WmTheme {
  static ThemeData light() => _build(WmColors.light, Brightness.light);
  static ThemeData dark() => _build(WmColors.dark, Brightness.dark);

  static ThemeData _build(WmColors colors, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.primary,
      onSecondary: colors.onPrimary,
      error: colors.error,
      onError: colors.onPrimary,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.border,
    );

    // Six styles mapped onto Material's TextTheme names, coloured once here.
    final textTheme = const TextTheme(
      displaySmall: WmTypography.display,
      titleLarge: WmTypography.title,
      titleMedium: WmTypography.heading,
      bodyLarge: WmTypography.body,
      bodyMedium: WmTypography.body,
      bodySmall: WmTypography.caption,
      labelLarge: WmTypography.button,
      labelSmall: WmTypography.caption,
    ).apply(bodyColor: colors.textPrimary, displayColor: colors.textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colors.background,
      extensions: [colors],
      materialTapTargetSize: MaterialTapTargetSize.padded, // 48 x 48 minimum
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: WmTypography.heading.copyWith(
          color: colors.textPrimary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: WmSpacing.lg,
          vertical: WmSpacing.md,
        ),
        hintStyle: WmTypography.body.copyWith(color: colors.textSecondary),
        errorStyle: WmTypography.caption.copyWith(color: colors.error),
        border: _outline(colors.border),
        enabledBorder: _outline(colors.border),
        focusedBorder: _outline(colors.primary, width: 2),
        errorBorder: _outline(colors.error),
        focusedErrorBorder: _outline(colors.error, width: 2),
      ),
    );
  }

  static OutlineInputBorder _outline(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: WmRadius.inputAll,
        borderSide: BorderSide(color: color, width: width),
      );
}
