// packages/wm_ui/lib/src/components/segmented_control.dart
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Pill segmented control with a sliding selection.
/// [segments] keeps insertion order: {value: label}.
class PillSwitcher<T> extends StatelessWidget {
  const PillSwitcher({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  final Map<T, String> segments;
  final T selected;

  /// Null = disabled.
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);
    final keys = segments.keys.toList();
    final n = keys.length;
    final index = keys.indexOf(selected);

    return Container(
      padding: const EdgeInsets.all(WmSpacing.xs),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: WmRadius.pillAll,
        border: Border.all(color: colors.neutralBg, width: 1.8),
      ),
      child: Stack(
        children: [
          // The sliding thumb, sized to one segment.
          Positioned.fill(
            child: AnimatedAlign(
              duration: duration,
              curve: WmMotion.curve,
              alignment: Alignment(n == 1 ? 0 : -1 + 2 * index / (n - 1), 0),
              child: FractionallySizedBox(
                widthFactor: 1 / n,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.textPrimary,
                    borderRadius: WmRadius.pillAll,
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (final key in keys)
                Expanded(
                  child: _Segment(
                    label: segments[key]!,
                    selected: key == selected,
                    onTap: onChanged == null || key == selected
                        ? null
                        : () {
                            HapticFeedback.selectionClick();
                            onChanged!(key);
                          },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          // 40 + 4 px track padding on each side = 48 touch target.
          constraints: const BoxConstraints(
            minHeight: WmSizes.touchTarget - 2 * WmSpacing.xs,
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: WmSpacing.sm),
              child: AnimatedDefaultTextStyle(
                duration: WmMotion.of(context),
                curve: WmMotion.curve,
                textAlign: TextAlign.center,
                style: WmTypography.caption.copyWith(
                  color: selected ? colors.surface : colors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
                // Shrinks to fit, so large text never splits a word.
                child: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
