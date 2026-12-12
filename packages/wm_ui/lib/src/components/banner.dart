import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

class WmBanner extends StatelessWidget {
  const WmBanner({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onTap,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.wmColors;
    final body = Container(
      padding: const EdgeInsets.all(WmSpacing.lg),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: WmRadius.cardAll,
        border: Border.all(color: c.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: WmSizes.icon, color: c.textSecondary),
          const SizedBox(width: WmSpacing.md),
          Expanded(
            child: Text(message, style: WmTypography.body.copyWith(color: c.textPrimary)),
          ),
          if (actionLabel != null) ...[
            const SizedBox(width: WmSpacing.md),
            Text(
              actionLabel!,
              style: WmTypography.button.copyWith(color: c.primary),
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return MergeSemantics(child: body);
    return WmPressable(onTap: onTap, builder: (_) => body);
  }
}