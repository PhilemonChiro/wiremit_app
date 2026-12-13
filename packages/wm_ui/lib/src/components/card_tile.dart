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
    required this.lastFour,
    this.status,
    this.onTap,
  });

  final String title;
  final String lastFour;

  /// Usually a StatusChip, e.g. 'In Apple Wallet'.
  final Widget? status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return WmPressable(
      onTap: onTap,
      builder: (_) => Container(
        padding: const EdgeInsets.all(WmSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: WmRadius.cardAll,
        ),
        child: Row(
          children: [
            const SizedBox(width: 64, child: CardArt()),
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
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   Text(
                    '•••• $lastFour',
                    semanticsLabel: 'ending $lastFour',
                    style: WmTypography.caption.copyWith(
                      color: colors.textSecondary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (status != null) ...[
                    const SizedBox(height: WmSpacing.sm),
                    status!,
                  ],
                 ],)
                ],
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: WmSpacing.sm),
              Icon(CupertinoIcons.chevron_forward, size: WmSizes.icon, color: colors.border),
            ],
          ],
        ),
      ),
    );
  }
}

class CardArt extends StatelessWidget {
  const CardArt({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return AspectRatio(
      aspectRatio: 85.6 / 53.98,
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth;
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.cardFace,
              borderRadius:  WmRadius.cardAll,
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -w * 0.12,
                  top: -w * 0.08,
                  child: ExcludeSemantics(
                    child: Image.asset(
                      'assets/brand/Wiremit-logo.png',
                      height: w * 0.60,
                      color: colors.onCardFace.withValues(alpha: 0.08),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}