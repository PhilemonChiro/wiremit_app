import 'dart:ui' show FontFeature;

import 'package:flutter/cupertino.dart';
import 'package:wm_ui/wm_ui.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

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
    return WmPressable(
      onTap: onTap,
      builder: (_) => Container(
        padding: const EdgeInsets.all(WmSpacing.md),
        height: 70,
        decoration: BoxDecoration(
          color: colors.neutralBg,
          borderRadius: WmRadius.cardAll,
        ),
        child: Row(
          children: [
          ?leading,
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
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
