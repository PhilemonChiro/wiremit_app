import 'package:flutter/painting.dart';

/// Spacing on the 4 pt grid.
abstract final class WmSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// Horizontal padding for every screen.
  static const double screen = 20;

  static const EdgeInsets screenInsets = EdgeInsets.symmetric(
    horizontal: screen,
  );
}

/// Corner radii. Inputs 8, cards 12, buttons and chips are pills.
abstract final class WmRadius {
  static const double input = 8;
  static const double card = 12;
  static const double pill = 999;

  static const BorderRadius inputAll = BorderRadius.all(Radius.circular(input));
  static const BorderRadius cardAll = BorderRadius.all(Radius.circular(card));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Fixed component sizes from the design language.
abstract final class WmSizes {
  /// Minimum tap area for anything interactive, in both directions.
  static const double touchTarget = 48;

  /// Primary and secondary button height.
  static const double buttonHeight = 52;

  static const double icon = 24;
  static const double iconStroke = 1.5;
}
