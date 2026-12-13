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
    final c = context.wmColors;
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           AnimatedContainer(
      duration: duration,
      curve: WmMotion.curve,
      width: WmSizes.icon,
      height: WmSizes.icon,
      decoration: BoxDecoration(
        color: value ? (enabled ? c.primary : c.neutralBg) : c.surface,
        borderRadius: WmRadius.inputAll,
        border: value
            ? null
            : Border.all(
                color: showError ? c.error : (enabled ? c.border : c.divider),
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
            color: enabled ? c.onPrimary : c.textSecondary,
          ),
        ),
      ),
    ),
              const SizedBox(width: WmSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: WmTypography.body.copyWith(
                    color: enabled ? c.textPrimary : c.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
        if (linkLabel != null)
          Padding(
            padding: const EdgeInsets.only(left: WmSizes.icon + WmSpacing.md),
            child: WmPressable(
              onTap: onLinkTap,
              builder: (_) => ConstrainedBox(
                constraints: const BoxConstraints(minHeight: WmSizes.touchTarget),
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: 1,
                  child: Text(
                    linkLabel!,
                    style: WmTypography.caption.copyWith(
                      color: c.textPrimary,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: c.textPrimary,
                    ),
                  ),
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
                style: WmTypography.caption.copyWith(color: c.error),
              ),
            ),
          ),
      ],
    );
  }
}