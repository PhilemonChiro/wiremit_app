import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/result.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wiremit_app/features/identity/controllers/liveness_controller.dart';
import 'package:wiremit_app/features/identity/models/liveness_model.dart';
import 'package:wm_ui/wm_ui.dart';

class LivenessStep extends ConsumerWidget {
  const LivenessStep({super.key, this.preview});

  final Widget? preview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveness = ref.watch(livenessProvider);
    final LivenessModel(:checks, :done, :result) = liveness;

    ref.listen(livenessProvider, (previous, next) {
      if (next.done > (previous?.done ?? 0)) HapticFeedback.mediumImpact();
    });

    if (result == .failed || result == .timedOut) {
      return ResultView(
        icon: CupertinoIcons.person_crop_circle_badge_exclam,
        title: 'Liveness failed',
        message: result == .timedOut
            ? 'We ran out of time. Hold your phone at eye level and follow each prompt as it appears.'
            : 'We couldn\'t see your face clearly. Find good light, take off glasses or a hat, and keep your face inside the oval.',
        actionLabel: 'Try again',
        onAction: ref.read(livenessProvider.notifier).retry,
        onBack: () => ref.read(identityProvider.notifier).goTo(.document),
      );
    }

    final passed = result == .passed;
    return Column(
      spacing: WmSpacing.lg,
      children: [
        Expanded(
          child: Center(
            child: CameraFrame.face(
              progress: liveness.progress,
              status: passed ? .success : .idle,
              preview: preview,
            ),
          ),
        ),
        // Read out by screen readers each time the prompt changes.
        Semantics(
          liveRegion: true,
          child: Text(
            passed ? 'All done' : checks[done].prompt,
            style: WmTypography.title,
            textAlign: TextAlign.center,
          ),
        ),
        const Text(
          'Good light, no glasses or hat',
          style: WmTypography.caption,
        ),
        Wrap(
          alignment: .center,
          spacing: WmSpacing.sm,
          runSpacing: WmSpacing.sm,
          children: [
            for (final (i, check) in checks.indexed)
              StatusChip(
                check.label,
                icon: CupertinoIcons.check_mark,
                withIcon: i < done,
                withBorder: i >= done,
                status: i < done
                    ? .success
                    : i == done
                    ? .neutral
                    : .transparent,
              ),
          ],
        ),
        const SizedBox(height: WmSpacing.lg),
      ],
    );
  }
}
