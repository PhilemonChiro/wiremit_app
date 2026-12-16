import 'package:flutter/cupertino.dart';
import 'package:wm_ui/wm_ui.dart';

/// Wallet-style card row: mini card art, name, last four, status, chevron.
class CardTile extends StatelessWidget {
  const CardTile({
    super.key,
    required this.title,
    required this.subTitle,
    this.onTap,
    this.trailing,
    this.leading,
  });

  final String title;
  final String subTitle;
  final Widget? trailing;
  final Widget? leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    // With large text, the status goes below the name instead of beside it.
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    return WmPressable(
      onTap: onTap,
      builder: (_) => Container(
        padding: const EdgeInsets.all(WmSpacing.md),
        constraints: const BoxConstraints(minHeight: 70),
        decoration: BoxDecoration(
          color: colors.neutralBg,
          borderRadius: WmRadius.cardAll,
        ),
        child: Row(
          children: [
            if (leading != null) SizedBox(width: 56, child: leading),
            const SizedBox(width: WmSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: WmTypography.body.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: WmTypography.caption.copyWith(
                      color: colors.textSecondary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (largeText) ?trailing,
                ],
              ),
            ),
            if (!largeText) ?trailing,
          ],
        ),
      ),
    );
  }
}
