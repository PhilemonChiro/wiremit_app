import 'package:flutter/widgets.dart';

abstract final class WmMotion {
  static const Duration standard = Duration(milliseconds: 200);
  static const Curve curve = Curves.easeOut;

  /// True when the user has asked the OS to reduce or remove animations.
  static bool reduceMotion(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  /// The duration to use for an animation in [context]:
  /// [standard] normally, [Duration.zero] when reduce motion is on.
  static Duration of(BuildContext context) =>
      reduceMotion(context) ? Duration.zero : standard;

  /// Slow ambient loop for loading skeletons (not a transition).
  static const Duration pulse = Duration(milliseconds: 1200);

  /// The same check for places above MediaQuery, such as
  /// MaterialApp.themeAnimationDuration in main.dart.
  static Duration get platformDefault {
    final features =
        WidgetsBinding.instance.platformDispatcher.accessibilityFeatures;
    return features.disableAnimations ? Duration.zero : standard;
  }
}
