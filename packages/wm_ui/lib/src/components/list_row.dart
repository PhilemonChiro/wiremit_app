import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

/// One row: leading (avatar/icon), title + subtitle, trailing (amount, chip…).
/// Tappable rows highlight on press like iOS table cells (no scale).
class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  Widget _body(BuildContext context, {bool pressed = false}) {
    final colors = context.wmColors;
    return AnimatedContainer(
      duration: WmMotion.of(context),
      curve: WmMotion.curve,
      color: pressed ? colors.neutralBg : colors.neutralBg.withValues(alpha: 0),
      constraints: const BoxConstraints(minHeight: WmSizes.touchTarget),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: WmSpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: WmTypography.body.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: WmTypography.caption.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: WmSpacing.md),
            trailing!,
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (onTap == null) return MergeSemantics(child: _body(context));
    return WmPressable(
      onTap: onTap,
      pressedScale: 1,
      builder: (pressed) => _body(context, pressed: pressed),
    );
  }
}
