import 'dart:ui' show FontFeature;
import 'package:flutter/cupertino.dart';

import '../tokens/tokens.dart';
import 'card_art.dart';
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
    final c = context.wmColors;
    return WmPressable(
      onTap: onTap,
      builder: (_) => Container(
        padding: const EdgeInsets.all(WmSpacing.lg),
        decoration: BoxDecoration(
          color: c.surface,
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
                      color: c.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '•••• $lastFour',
                    semanticsLabel: 'ending $lastFour',
                    style: WmTypography.caption.copyWith(
                      color: c.textSecondary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (status != null) ...[
                    const SizedBox(height: WmSpacing.sm),
                    status!,
                  ],
                ],
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: WmSpacing.sm),
              Icon(CupertinoIcons.chevron_forward, size: WmSizes.icon, color: c.border),
            ],
          ],
        ),
      ),
    );
  }
}