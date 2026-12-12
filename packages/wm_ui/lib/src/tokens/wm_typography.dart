import 'dart:ui' show FontFeature;
import 'package:flutter/painting.dart';

abstract final class WmTypography {
  static const String _family = 'Poppins';
  static const String _package = 'wm_ui';

  /// 32 / 40 SemiBold. Amounts and balances, with tabular figures.
  static const display = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// 22 / 28 SemiBold. Screen titles, liveness prompts.
  static const title = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// 17 / 24 Medium. Section headings, app bar.
  static const heading = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 17,
    height: 24 / 17,
    fontWeight: FontWeight.w500,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// 15 / 22 Regular. Default text.
  static const body = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w400,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// 13 / 18 Regular. Hints, labels, metadata.
  static const caption = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// 15 / 20 SemiBold. Buttons.
  static const button = TextStyle(
    fontFamily: _family,
    package: _package,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even,
  );
}