import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Pulses a whole placeholder layout with ONE animation.
class Skeleton extends StatefulWidget {
  const Skeleton({
    super.key,
    required this.child,
    this.semanticLabel = 'Loading',
  });

  final Widget child;
  final String semanticLabel;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: WmMotion.pulse,
  );
  late final Animation<double> _opacity = Tween(
    begin: 1.0,
    end: 0.45,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Re-checked whenever MediaQuery changes, so toggling the setting applies live.
    if (WmMotion.reduceMotion(context)) {
      _controller
        ..stop()
        ..value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      child: ExcludeSemantics(
        child: FadeTransition(opacity: _opacity, child: widget.child),
      ),
    );
  }
}

/// A grey placeholder shape. Width null = fill available width.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = WmRadius.input,
  });

  const SkeletonBox.circle(double size, {super.key})
    : width = size,
      height = size,
      radius = size / 2;

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.wmColors.border,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
