import 'package:flutter/material.dart';

@immutable
class WmColors extends ThemeExtension<WmColors> {
  const WmColors({
    required this.primary,
    required this.primaryPressed,
    required this.onPrimary,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.successBg,
    required this.warningBg,
    required this.errorBg,
    required this.neutralBg,
  });

  // Brand / actions
  final Color primary;
  final Color primaryPressed;
  final Color onPrimary;

  // Surfaces
  final Color background;
  final Color surface;

  // Text and lines
  final Color textPrimary;
  final Color textSecondary;
  final Color border;

  // Status (text/icon colour)
  final Color success;
  final Color warning;
  final Color error;

  // Status chip backgrounds (paired with the status colour above)
  final Color successBg;
  final Color warningBg;
  final Color errorBg;
  final Color neutralBg; // Cancelled chip, paired with textSecondary

  static const light = WmColors(
    primary: Color(0xFF1B7A3E),
    primaryPressed: Color(0xFF145C2E),
    onPrimary: Color(0xFFFFFFFF),
    background: Color(0xFFF6F8F7),
    surface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF111814),
    textSecondary: Color(0xFF56615B),
    border: Color(0xFF7F8A84),
    success: Color(0xFF1B7A3E),
    warning: Color(0xFF8A5300),
    error: Color(0xFFB3261E),
    successBg: Color(0xFFE3F3E8),
    warningBg: Color(0xFFFFF1D6),
    errorBg: Color(0xFFFCE8E6),
    neutralBg: Color(0xFFEDF0EE),
  );

  static const dark = WmColors(
    primary: Color(0xFF5CCB86),
    primaryPressed: Color(0xFF46B371),
    onPrimary: Color(0xFF06210F),
    background: Color(0xFF0E1210),
    surface: Color(0xFF191E1B),
    textPrimary: Color(0xFFECF0EE),
    textSecondary: Color(0xFFA6B0AA),
    border: Color(0xFF6E7973),
    success: Color(0xFF5CCB86),
    warning: Color(0xFFF0B54A),
    error: Color(0xFFFF8F85),
    successBg: Color(0xFF16351F),
    warningBg: Color(0xFF3A2B0C),
    errorBg: Color(0xFF45191A),
    neutralBg: Color(0xFF262C29),
  );

  @override
  WmColors copyWith({
    Color? primary,
    Color? primaryPressed,
    Color? onPrimary,
    Color? background,
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? success,
    Color? warning,
    Color? error,
    Color? successBg,
    Color? warningBg,
    Color? errorBg,
    Color? neutralBg,
  }) {
    return WmColors(
      primary: primary ?? this.primary,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      onPrimary: onPrimary ?? this.onPrimary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      successBg: successBg ?? this.successBg,
      warningBg: warningBg ?? this.warningBg,
      errorBg: errorBg ?? this.errorBg,
      neutralBg: neutralBg ?? this.neutralBg,
    );
  }

  @override
  WmColors lerp(WmColors? other, double t) {
    if (other is! WmColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return WmColors(
      primary: l(primary, other.primary),
      primaryPressed: l(primaryPressed, other.primaryPressed),
      onPrimary: l(onPrimary, other.onPrimary),
      background: l(background, other.background),
      surface: l(surface, other.surface),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      border: l(border, other.border),
      success: l(success, other.success),
      warning: l(warning, other.warning),
      error: l(error, other.error),
      successBg: l(successBg, other.successBg),
      warningBg: l(warningBg, other.warningBg),
      errorBg: l(errorBg, other.errorBg),
      neutralBg: l(neutralBg, other.neutralBg),
    );
  }
}

/// Shorthand: `context.wmColors.primary`.
extension WmColorsX on BuildContext {
  WmColors get wmColors => Theme.of(this).extension<WmColors>()!;
}