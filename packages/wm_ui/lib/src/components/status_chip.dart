import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Visual tone of a status. The app maps its own statuses onto these:
/// Pending → warning, Paid/Active → success, Failed → error,
/// Cancelled → neutral (brief's rule).
enum WmStatus { success, warning, error, neutral }

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key, required this.status});

  final String label;
  final WmStatus status;

  @override
  Widget build(BuildContext context) {
    final c = context.wmColors;

    // (background, dot, text)
    final (bg, dot, fg) = switch (status) {
      WmStatus.success => (c.successBg, c.success, c.success),
      WmStatus.warning => (c.warningBg, c.warning, c.textPrimary),
      WmStatus.error => (c.errorBg, c.error, c.error),
      WmStatus.neutral => (c.neutralBg, c.textSecondary, c.textSecondary),
    };

    return Semantics(
      label: 'Status: $label',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(color: bg, borderRadius: WmRadius.pillAll),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WmSpacing.md,
            vertical: WmSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox( width: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                  child: const SizedBox.square(dimension: WmSpacing.sm),
                ),
              ),
              const SizedBox(width: WmSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  style: WmTypography.caption.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}