import 'package:flutter/material.dart';
import  '../tokens/tokens.dart';

/// Builds Material ThemeData from the Wiremit tokens.
/// The app only ever calls WmTheme.light() / WmTheme.dark().
abstract final class WmTheme {
  static ThemeData light() => _build(WmColors.light, Brightness.light);
  static ThemeData dark() => _build(WmColors.dark, Brightness.dark);

  static ThemeData _build(WmColors c, Brightness brightness) {

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.primary,
      onSecondary: c.onPrimary,
      error: c.error,
      onError: c.onPrimary,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      outline: c.border,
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
    ).apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: c.background,
      extensions: [c],
      materialTapTargetSize: MaterialTapTargetSize.padded, // 48 x 48 minimum
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: WmTypography.heading.copyWith(color: c.textPrimary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: WmSpacing.lg,
          vertical: WmSpacing.md,
        ),
        hintStyle: WmTypography.body.copyWith(color: c.textSecondary),
        errorStyle: WmTypography.caption.copyWith(color: c.error),
        border: _outline(c.border),
        enabledBorder: _outline(c.border),
        focusedBorder: _outline(c.primary, width: 2),
        errorBorder: _outline(c.error),
        focusedErrorBorder: _outline(c.error, width: 2),
      ),
    );
  }

  static OutlineInputBorder _outline(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: WmRadius.inputAll,
        borderSide: BorderSide(color: color, width: width),
      );
}