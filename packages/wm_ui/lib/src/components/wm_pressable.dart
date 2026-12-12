// packages/wm_ui/lib/src/components/wm_pressable.dart
import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// on press: a slight scale-down, no ripple.
/// Every tappable wm_ui component is built on this.
class WmPressable extends StatefulWidget {
  const WmPressable({
    super.key,
    required this.onTap,
    required this.builder,
    this.semanticLabel,
    this.pressedScale = 0.97, 
  });

  final VoidCallback? onTap;
  final Widget Function(bool pressed) builder;
  final String? semanticLabel;
   final double pressedScale;

  @override
  State<WmPressable> createState() => _WmPressableState();
}

class _WmPressableState extends State<WmPressable> {
  bool _pressed = false;

  void _set(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: enabled,
        label: widget.semanticLabel,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: enabled ? (_) => _set(true) : null,
          onTapUp: (_) => _set(false),
          onTapCancel: () => _set(false),
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _pressed ? widget.pressedScale : 1,
            duration: WmMotion.of(context),
            curve: WmMotion.curve,
            child: widget.builder(_pressed),
          ),
        ),
      ),
    );
  }
}