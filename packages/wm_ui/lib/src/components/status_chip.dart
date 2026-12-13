import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Visual tone of a status. The app maps its own statuses onto these:
/// Pending → warning, Paid/Active → success, Failed → error,
/// Cancelled → neutral (brief's rule).
enum WmStatus { success, warning, error, neutral }

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key, required this.status,this.icon});

  final String label;
  final WmStatus status;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;

    // (background, dot, text)
    final (bg, dot, fg) = switch (status) {
      WmStatus.success => (colors.successBg, colors.success, colors.textPrimary),
      WmStatus.warning => (colors.warningBg, colors.warning, colors.textPrimary),
      WmStatus.error => (colors.errorBg, colors.error, colors.textPrimary),
      WmStatus.neutral => (colors.neutralBg, colors.textSecondary, colors.textPrimary),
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
           
          if(icon != null) Icon(icon,size: 15,)
          else
             DecoratedBox(
               decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
               child: const SizedBox.square(dimension: WmSpacing.sm),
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