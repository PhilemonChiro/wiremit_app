// packages/wm_ui/lib/src/tokens/wm_colors.dart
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
    required this.divider,
    required this.success,
    required this.warning,
    required this.error,
    required this.successBg,
    required this.warningBg,
    required this.errorBg,
    required this.neutralBg,
    required this.cardFace,
    required this.onCardFace,
    required this.transparent,
  });

  // Brand / actions
  final Color primary;
  final Color primaryPressed;
  final Color onPrimary; // also used on error fills

  // Surfaces
  final Color background;
  final Color surface;

  // Text and lines
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color divider;

  // Status (text/icon colour)
  final Color success;
  final Color warning;
  final Color error;

  // Status chip backgrounds
  final Color successBg;
  final Color warningBg;
  final Color errorBg;
  final Color neutralBg;

  // Card artwork
  final Color cardFace;
  final Color onCardFace;
  final Color transparent;

  static const light = WmColors(
    primary: Color(0xFF0F7A4A),
    primaryPressed: Color(0xFF0A5F39),
    onPrimary: Color(0xFFFFFFFF),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF111113),
    textSecondary: Color(0xFF5E5E66),
    border: Color(0xFF86868E),
    divider: Color(0xFFE3E3E8),
    success: Color(0xFF0F7A4A),
    warning: Color(0xFF94560A),
    error: Color(0xFFC4251C),
    successBg: Color(0xFFC0FFDE),
    warningBg: Color(0xFFFFE8C2),
    errorBg: Color(0xFFFFCFC7),
    neutralBg: Color(0xFFDFDFDF),
    cardFace: Color(0xFF0B3D2A),
    onCardFace: Color(0xFFF2F2F5),
    transparent: Color(0x00000000),
  );

  static const dark = WmColors(
    primary: Color(0xFF34C76A),
    primaryPressed: Color(0xFF2BAE5B),
    onPrimary: Color(0xFF03200E),
    background: Color(0xFF0A0A0B),
    surface: Color(0xFF1C1C1E),
    textPrimary: Color(0xFFF2F2F5),
    textSecondary: Color(0xFFA1A1A9),
    border: Color(0xFF727279),
    divider: Color(0xFF2C2C2E),
    success: Color(0xFF34C76A),
    warning: Color(0xFFFFB340),
    error: Color(0xFFFF6B61),
    successBg: Color(0xFF16301F),
    warningBg: Color(0xFF3A2A10),
    errorBg: Color(0xFF3F1917),
    neutralBg: Color(0xFF2C2C2E),
    cardFace: Color(0xFF1F6B40),
    onCardFace: Color(0xFFF2F2F5),
    transparent: Color(0x00000000),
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
    Color? divider,
    Color? success,
    Color? warning,
    Color? error,
    Color? successBg,
    Color? warningBg,
    Color? errorBg,
    Color? neutralBg,
    Color? cardFace,
    Color? onCardFace,
    Color? transparent,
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
      divider: divider ?? this.divider,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      successBg: successBg ?? this.successBg,
      warningBg: warningBg ?? this.warningBg,
      errorBg: errorBg ?? this.errorBg,
      neutralBg: neutralBg ?? this.neutralBg,
      cardFace: cardFace ?? this.cardFace,
      onCardFace: onCardFace ?? this.onCardFace,
      transparent: transparent ?? this.transparent,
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
      divider: l(divider, other.divider),
      success: l(success, other.success),
      warning: l(warning, other.warning),
      error: l(error, other.error),
      successBg: l(successBg, other.successBg),
      warningBg: l(warningBg, other.warningBg),
      errorBg: l(errorBg, other.errorBg),
      neutralBg: l(neutralBg, other.neutralBg),
      cardFace: l(cardFace, other.cardFace),
      onCardFace: l(onCardFace, other.onCardFace),
      transparent: l(transparent, other.transparent),
    );
  }
}

/// Shorthand: `context.wmColors.primary`.
extension WmColorsX on BuildContext {
  WmColors get wmColors => Theme.of(this).extension<WmColors>()!;
}
