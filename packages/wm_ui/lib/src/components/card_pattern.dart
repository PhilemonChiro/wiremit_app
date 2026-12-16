import 'dart:math';

import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Card background with fine woven lines, like the ones on a banknote.
class CardPattern extends StatelessWidget {
  const CardPattern({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return ClipRRect(
      borderRadius: WmRadius.cardAll,
      child: ColoredBox(
        color: colors.cardFace,
        // Keeps the lines from being redrawn while the page scrolls.
        child: RepaintBoundary(
          child: CustomPaint(painter: _Lines(colors.onCardFace), child: child),
        ),
      ),
    );
  }
}

class _Lines extends CustomPainter {
  const _Lines(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      // Clear behind the text, stronger towards the right.
      ..shader = LinearGradient(
        colors: [color.withValues(alpha: 0), color.withValues(alpha: 0.28)],
        stops: const [0.35, 1],
      ).createShader(box);

    const lines = 22;
    for (var i = 0; i < lines; i++) {
      final path = Path();
      for (var x = 0.0; x <= size.width; x += 4) {
        final t = x / size.width * 2 * pi;
        final wave = sin(t * 1.2 + i * 0.14) * cos(t * 0.5 + i * 0.05);
        final y = size.height * (0.5 + wave * (0.15 + i * 0.028));
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_Lines old) => old.color != color;
}
