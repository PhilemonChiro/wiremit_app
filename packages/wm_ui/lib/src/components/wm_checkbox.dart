import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

class WmCheckbox extends StatelessWidget {
  const WmCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.errorText,
    this.linkLabel,
    this.onLinkTap,
  });

  final bool value;

  final ValueChanged<bool>? onChanged;
  final String label;

  final String? errorText;
  final String? linkLabel;
  final VoidCallback? onLinkTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);
    final enabled = onChanged != null;
    final showError = errorText != null && !value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        MergeSemantics(
          child: Semantics(
            checked: value,
            enabled: enabled,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: enabled
                  ? () {
                      HapticFeedback.selectionClick();
                      onChanged!(!value);
                    }
                  : null,
              child: Row(
                crossAxisAlignment: .start,
                children: [
                  AnimatedContainer(
                    duration: duration,
                    curve: WmMotion.curve,
                    width: WmSizes.icon,
                    height: WmSizes.icon,
                    decoration: BoxDecoration(
                      color: value
                          ? (enabled ? colors.primary : colors.neutralBg)
                          : colors.surface,
                      borderRadius: WmRadius.inputAll,
                      border: value
                          ? null
                          : Border.all(
                              color: showError
                                  ? colors.error
                                  : (enabled ? colors.border : colors.divider),
                              width: 1.5,
                            ),
                    ),
                    child: AnimatedOpacity(
                      opacity: value ? 1 : 0,
                      duration: duration,
                      curve: WmMotion.curve,
                      child: AnimatedScale(
                        scale: value ? 1 : 0.5,
                        duration: duration,
                        curve: WmMotion.curve,
                        child: Icon(
                          CupertinoIcons.checkmark_alt,
                          size: WmSizes.icon * 0.75,
                          color: enabled
                              ? colors.onPrimary
                              : colors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: WmSpacing.md),
                  Expanded(
                    child: Wrap(
                      spacing: WmSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          label,
                          style: WmTypography.body.copyWith(
                            color: enabled
                                ? colors.textPrimary
                                : colors.textSecondary,
                          ),
                        ),
                        if (linkLabel != null)
                          WmPressable(
                            onTap: onLinkTap,
                            builder: (_) => Text(
                              linkLabel!,
                              style: WmTypography.caption.copyWith(
                                color: colors.textPrimary,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                                decorationColor: colors.textPrimary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        if (showError)
          Padding(
            padding: const EdgeInsets.only(left: WmSizes.icon + WmSpacing.md),
            child: Semantics(
              liveRegion: true,
              child: Text(
                errorText!,
                style: WmTypography.caption.copyWith(color: colors.error),
              ),
            ),
          ),
      ],
    );
  }
}
