import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/result.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wiremit_app/features/identity/controllers/liveness_controller.dart';
import 'package:wiremit_app/features/identity/models/liveness_model.dart';
import 'package:wiremit_app/features/identity/views/liveness_step.dart';
import 'package:wiremit_app/features/identity/views/review_step.dart';
import 'package:wiremit_app/features/identity/views/verification_step.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:wiremit_app/features/identity/views/camera_gate.dart';

class Identity extends ConsumerWidget {
  const Identity({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final identity = ref.watch(identityProvider);
    final step = identity.step;
    void close() => Navigator.pop(context);

    return PopScope(
      canPop: !identity.submitting,
      child: Scaffold(
        appBar: AppBar(
          title: Text(step.pageTitle),
          automaticallyImplyLeading: false,
          leading: switch (step) {
            .document => BackButton(onPressed: close),
            .review when !identity.submitting => BackButton(
              onPressed: () =>
                  ref.read(identityProvider.notifier).goTo(.document),
            ),
            _ => null,
          },
          actions: [
            if (step == .liveness) ...[
              if (kDebugMode) const _DebugMenu(),
              CloseButton(onPressed: close),
            ],
            SizedBox(width: WmSpacing.xs),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: WmSpacing.screen),
            child: Column(
              spacing: WmSpacing.md,
              children: [
                if (step != .submitted)
                  StepIndicator(
                    current: step.index + 1,
                    total: 3,
                    label: step.label,
                  ),
                Expanded(
                  child: switch (step) {
                    .document => const VerificationStep(),
                    .liveness => CameraGate(
                      lens: .front,
                      builder: (preview) => LivenessStep(preview: preview),
                    ),
                    .review => const ReviewStep(),
                    .submitted => ResultView(
                      success: true,
                      icon: CupertinoIcons.checkmark_alt,
                      title: 'Submitted',
                      message: 'Thank you. We\'re checking your photos now. You can follow the status on your home screen.',
                      actionLabel: 'Done',
                      onAction: close,
                    ),
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Debug builds only: choose how the liveness check ends.
class _DebugMenu extends ConsumerWidget {
  const _DebugMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<LivenessResult>(
      tooltip: 'Debug: liveness result',
      icon: const Icon(CupertinoIcons.ant),
      initialValue: LivenessNotifier.debugResult,
      onSelected: (result) {
        LivenessNotifier.debugResult = result;
        ref.read(livenessProvider.notifier).retry();
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: .passed, child: Text('Pass')),
        PopupMenuItem(value: .failed, child: Text('Fail a check')),
        PopupMenuItem(value: .timedOut, child: Text('Time out')),
      ],
    );
  }
}
