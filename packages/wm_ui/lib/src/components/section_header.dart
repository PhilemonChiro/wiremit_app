import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

/// Section title with an optional quiet action ("See all", "Manage").
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.actionLabel, this.onAction});

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: WmTypography.heading.copyWith(color: colors.textPrimary),
            ),
          ),
        ),
        if (actionLabel != null)
          WmPressable(
            onTap: onAction,
            builder: (_) => ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: WmSizes.touchTarget,
                minWidth: WmSizes.touchTarget,
              ),
              child: Center(
                widthFactor: 1,
                child: Text(
                  actionLabel!,
                  style: WmTypography.caption.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
