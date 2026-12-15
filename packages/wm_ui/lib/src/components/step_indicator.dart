import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Segmented progress for multi-step flows: "Step 2 of 3: Liveness".
class StepIndicator extends StatelessWidget {
  const StepIndicator({
    super.key,
    required this.current,
    required this.total,
    required this.label,
  }) : assert(current >= 1 && current <= total);

  /// 1-based: 1 = first step.
  final int current;
  final int total;

  /// Name of the current step, e.g. 'Identity document'.
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);
    final caption = 'Step $current of $total: $label';

    return Semantics(
      label: caption,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              for (var i = 1; i <= total; i++) ...[
                if (i > 1) const SizedBox(width: WmSpacing.sm),
                Expanded(
                  child: Container(
                    height: WmSpacing.xs,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: colors.divider,
                      borderRadius: WmRadius.pillAll,
                    ),
                    child: AnimatedFractionallySizedBox(
                      duration: duration,
                      curve: WmMotion.curve,
                      alignment: Alignment.centerLeft,
                      widthFactor: i <= current ? 1 : 0,
                      child: ColoredBox(color: colors.primary),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: WmSpacing.sm),
          Text(
            caption,
            style: WmTypography.caption.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
