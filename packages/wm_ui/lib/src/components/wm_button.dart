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
    this.active = true,
  }) : variant = WmButtonVariant.primary;

  const WmButton.secondary(
    this.label, {
    super.key,
    required this.onPressed,
    this.loading = false,
    this.loadingLabel,
    this.active = true,
  }) : variant = WmButtonVariant.secondary;

  const WmButton.text(
    this.label, {
    super.key,
    this.active = true,
    required this.onPressed,
  }) : variant = WmButtonVariant.text,
       loading = false,
       loadingLabel = null;

  final String label;
  final VoidCallback? onPressed;
  final WmButtonVariant variant;
  final bool active;

  /// Busy state: same colour and size, taps blocked, spinner + [loadingLabel].
  final bool loading;

  /// Short status shown while loading, e.g. 'Verifying…'. Optional.
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);
    final disabled = onPressed == null;
    final isText = variant == WmButtonVariant.text;
    final filled = variant == WmButtonVariant.primary;

    return Semantics(
      liveRegion: loading, // announces the loading label when it appears
      child: WmPressable(
        onTap: disabled || loading || !active ? null : onPressed,
        semanticLabel: loading && loadingLabel == null
            ? '$label, loading'
            : null,
        builder: (pressed) {
          final fg = disabled
              ? colors.textSecondary
              : !active
              ? colors.textSecondary
              : filled
              ? colors.onPrimary
              : (pressed ? colors.primaryPressed : colors.primary);
          final bg = !filled
              ? null
              : disabled
              ? colors.neutralBg
              : !active
              ? colors.neutralBg
              : (pressed ? colors.primaryPressed : colors.primary);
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
                  ? Border.all(color: disabled ? colors.border : fg, width: 1.5)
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

class WmRoundedButton extends StatelessWidget {
  const WmRoundedButton(
    this.label, {
    super.key,
    this.color,
    this.onPressed,
    this.icon,
  });

  final Color? color;
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return WmPressable(
      builder: (pressed) {
        return Column(
          spacing: WmSpacing.sm,
          children: [
            AnimatedContainer(
              duration: WmMotion.of(context),
              curve: WmMotion.curve,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color ?? context.wmColors.neutralBg,
              ),
              padding: EdgeInsets.all(15),
              child: Icon(icon, size: 32),
            ),
            Text(
              label,
              style: WmTypography.caption,
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
      onTap: onPressed,
    );
  }
}
