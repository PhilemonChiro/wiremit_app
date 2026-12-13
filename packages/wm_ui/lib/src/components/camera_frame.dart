import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

enum CameraFrameStatus { idle, success, error }

/// Framing guide over a camera preview. [preview] is the live camera widget
class CameraFrame extends StatelessWidget {
  /// Corner brackets. Default ratio is an ID card; use 125 / 88 for a passport page.
  const CameraFrame.document({
    super.key,
    this.preview,
    this.status = CameraFrameStatus.idle,
    this.aspectRatio = 85.6 / 53.98,
    this.placeholderLabel = 'Camera preview',
  })  : _face = false,
        progress = 0;

  /// Oval with a progress ring (0–1) for liveness checks.
  const CameraFrame.face({
    super.key,
    this.preview,
    this.status = CameraFrameStatus.idle,
    this.progress = 0,
    this.placeholderLabel = 'Front camera',
  })  : _face = true,
        aspectRatio = 3 / 4;

  final Widget? preview;
  final CameraFrameStatus status;
  final double aspectRatio;
  final double progress;
  final String placeholderLabel;
  final bool _face;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final duration = WmMotion.of(context);

    final content = preview ??
        ColoredBox(
          color: colors.neutralBg,
          child: Center(
            child: Text(
              placeholderLabel,
              style: WmTypography.caption.copyWith(color: colors.textSecondary),
            ),
          ),
        );

    // Over a live camera image, white reads best; over the placeholder, use text colour.
    final idle = preview != null ? const Color(0xFFFFFFFF) : colors.textPrimary;
    final accent = switch (status) {
      CameraFrameStatus.idle => _face ? colors.primary : idle,
      CameraFrameStatus.success => colors.success,
      CameraFrameStatus.error => colors.error,
    };

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: accent),
        duration: duration,
        curve: WmMotion.curve,
        builder: (context, color, _) {
          if (!_face) {
            return ClipRRect(
              borderRadius: WmRadius.cardAll,
              child: CustomPaint(
                foregroundPainter: _CornersPainter(color: color!),
                child: SizedBox.expand(child: content),
              ),
            );
          }
          return TweenAnimationBuilder<double>(
            tween: Tween(end: progress.clamp(0, 1)),
            duration: duration,
            curve: WmMotion.curve,
            builder: (context, value, _) => CustomPaint(
              foregroundPainter: _RingPainter(
                progress: value,
                color: color!,
                track: colors.divider,
              ),
              child: Padding(
                padding: const EdgeInsets.all(WmSpacing.md),
                child: ClipOval(child: SizedBox.expand(child: content)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CornersPainter extends CustomPainter {
  _CornersPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const inset = WmSpacing.lg;
    const length = 32.0;
    const r = WmRadius.input;

    // (x direction, y direction) for each corner: TL, TR, BL, BR.
    for (final (sx, sy) in const [(1.0, 1.0), (-1.0, 1.0), (1.0, -1.0), (-1.0, -1.0)]) {
      final x = sx > 0 ? inset : size.width - inset;
      final y = sy > 0 ? inset : size.height - inset;
      final path = Path()
        ..moveTo(x, y + sy * length)
        ..lineTo(x, y + sy * r)
        ..quadraticBezierTo(x, y, x + sx * r, y)
        ..lineTo(x + sx * length, y);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_CornersPainter old) => old.color != color;
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.color, required this.track});

  final double progress;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 4.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawOval(rect, paint..color = track);
    if (progress > 0) {
      canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, paint..color = color);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}