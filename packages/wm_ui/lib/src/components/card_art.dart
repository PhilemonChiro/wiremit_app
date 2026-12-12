import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// ISO/IEC 7810 ID-1 bank card proportions.
const double kCardAspectRatio = 85.6 / 53.98;

class CardArt extends StatelessWidget {
  const CardArt({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = context.wmColors;
    return AspectRatio(
      aspectRatio: kCardAspectRatio,
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth;
          final ring = w * 0.7;
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: c.cardFace,
              borderRadius: BorderRadius.circular(w * 0.037),
            ),
            child: Stack(
              children: [
                Positioned(right: -ring * 0.32, top: -ring * 0.23, child: _Ring(ring, c.onCardFace)),
                Positioned(right: -ring * 0.05, top: -ring * 0.23, child: _Ring(ring, c.onCardFace)),
                if (child != null) Positioned.fill(child: child!),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring(this.size, this.color);

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.08), width: 1.5),
      ),
    );
  }
}