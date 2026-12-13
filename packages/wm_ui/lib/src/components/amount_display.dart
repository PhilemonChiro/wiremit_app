import 'dart:ui' show FontFeature;

import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

enum AmountSize { large, small }

/// A money amount. Formatting happens in the app (shared formatter);
/// this widget only displays, hides and announces it.
class AmountDisplay extends StatelessWidget {
  const AmountDisplay(
    this.text, {
    super.key,
    this.hidden = false,
    this.size = AmountSize.large,
    this.semanticLabel,
    this.color,
  });

  final String text;
  final bool hidden;
  final AmountSize size;

  /// What screen readers hear when visible (defaults to [text]).
  final String? semanticLabel;
  final Color? color;

  static const _mask = '••••••';

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);

    final base = size == AmountSize.large
        ? WmTypography.display
        : WmTypography.body.copyWith(
            fontWeight: FontWeight.w500,
            fontFeatures: const [FontFeature.tabularFigures()],
          );
    final style = base.copyWith(color: color ?? colors.textPrimary);

    return Semantics(
      label: hidden ? 'Amount hidden' : (semanticLabel ?? text),
      excludeSemantics: true,
      child: AnimatedSwitcher(
        duration: duration,
        switchInCurve: WmMotion.curve,
        switchOutCurve: WmMotion.curve,
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.centerLeft,
          children: [...previous, ?current],
        ),
        child: FittedBox(
          key: ValueKey(hidden),
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(hidden ? _mask : text, maxLines: 1, style: style,),
        ),
      ),
    );
  }
}
