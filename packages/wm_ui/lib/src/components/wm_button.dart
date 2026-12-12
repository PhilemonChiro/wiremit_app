// packages/wm_ui/lib/src/components/wm_button.dart
import 'package:flutter/cupertino.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

enum WmButtonVariant { primary, secondary, text }

class WmButton extends StatelessWidget {
  const WmButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.loading = false,
    this.loadingLabel,
  }) : variant = WmButtonVariant.primary;

  const WmButton.secondary(
    this.label, {
    super.key,
    required this.onPressed,
    this.loading = false,
    this.loadingLabel,
  }) : variant = WmButtonVariant.secondary;

  const WmButton.text(this.label, {super.key, required this.onPressed})
      : variant = WmButtonVariant.text,
        loading = false,
        loadingLabel = null;

  final String label;
  final VoidCallback? onPressed;
  final WmButtonVariant variant;

  /// Busy state: same colour and size, taps blocked, spinner + [loadingLabel].
  final bool loading;

  /// Short status shown while loading, e.g. 'Verifying…'. Optional.
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.wmColors;
    final duration = WmMotion.of(context);
    final disabled = onPressed == null;
    final isText = variant == WmButtonVariant.text;
    final filled = variant == WmButtonVariant.primary;

    return Semantics(
      liveRegion: loading, // announces the loading label when it appears
      child: WmPressable(
        onTap: disabled || loading ? null : onPressed,
        semanticLabel:
            loading && loadingLabel == null ? '$label, loading' : null,
        builder: (pressed) {
          final fg = disabled
              ? c.textSecondary
              : filled
                  ? c.onPrimary
                  : (pressed ? c.primaryPressed : c.primary);
          final bg = !filled
              ? null
              : disabled
                  ? c.neutralBg
                  : (pressed ? c.primaryPressed : c.primary);
          final textStyle = WmTypography.button.copyWith(color: fg);

          final idle = Text(
            label,
            key: const ValueKey('idle'),
            textAlign: TextAlign.center,
            style: textStyle,
          );

          final busy = Row(
            key: const ValueKey('busy'),
            mainAxisSize: MainAxisSize.min,
            children: [
              CupertinoActivityIndicator(color: fg, radius: 9),
              if (loadingLabel != null) ...[
                const SizedBox(width: WmSpacing.sm),
                Flexible(child: Text(loadingLabel!, style: textStyle)),
              ],
            ],
          );

          return AnimatedContainer(
            duration: duration,
            curve: WmMotion.curve,
            width: isText ? null : double.infinity,
            constraints: BoxConstraints(
              minHeight: isText ? WmSizes.touchTarget : WmSizes.buttonHeight,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: WmSpacing.xl,
              vertical: WmSpacing.md,
            ),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: WmRadius.pillAll,
              border: variant == WmButtonVariant.secondary
                  ? Border.all(color: disabled ? c.border : fg, width: 1.5)
                  : null,
            ),
            alignment: isText ? null : Alignment.center,
            child: AnimatedSwitcher(
              duration: duration,
              switchInCurve: WmMotion.curve,
              switchOutCurve: WmMotion.curve,
              child: loading ? busy : idle,
            ),
          );
        },
      ),
    );
  }
}