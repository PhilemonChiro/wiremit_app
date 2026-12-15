import 'package:flutter/material.dart';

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
    final colors = context.wmColors;
    final body = Container(
      padding: const EdgeInsets.all(WmSpacing.md),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: WmRadius.cardAll,
        border: DashedBorder(color: colors.divider),
        //Border.all(color: colors.divider, style: BorderStyle()),
      ),
      child: Row(
        children: [
          Icon(icon, size: WmSizes.icon, color: colors.textSecondary),
          const SizedBox(width: WmSpacing.md),
          Expanded(
            child: Text(
              message,
              style: WmTypography.body.copyWith(color: colors.textPrimary),
            ),
          ),
          if (actionLabel != null) ...[
            const SizedBox(width: WmSpacing.md),
            Text(
              actionLabel!,
              style: WmTypography.button.copyWith(color: colors.primary),
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return MergeSemantics(child: body);
    return WmPressable(onTap: onTap, builder: (_) => body);
  }
}

class DashedBorder extends Border {
  final Color color;

  const DashedBorder({this.color = Colors.black});

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection? textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius? borderRadius,
  }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = shape == BoxShape.circle
        ? (Path()..addOval(rect))
        : (Path()..addRRect((borderRadius ?? BorderRadius.zero).toRRect(rect)));

    for (final metric in path.computeMetrics()) {
      for (double i = 0; i < metric.length; i += 13) {
        canvas.drawPath(metric.extractPath(i, i + 8), paint);
      }
    }
  }
}
