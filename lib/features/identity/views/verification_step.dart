import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:camera/camera.dart';
import 'package:wiremit_app/features/identity/controllers/camera_controller.dart';
import 'package:wiremit_app/features/identity/views/camera_gate.dart';

import '../models/identity_model.dart';

class VerificationStep extends ConsumerStatefulWidget {
  const VerificationStep({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _VerifyStepState();
}

class _VerifyStepState extends ConsumerState<VerificationStep> {
  CameraLensDirection lens = .back;
  bool busy = false;

  Future<void> run(Future<String?> Function() action) async {
    setState(() => busy = true);
    final message = await action();
    if (!mounted) return;
    setState(() => busy = false);
    if (message == null) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<String?> takePhoto() async {
    final identity = ref.read(identityProvider.notifier);
    try {
      final photo = await ref.read(cameraProvider(lens).notifier).capture();
      await identity.documentCaptured(photo);
      return null;
    } on CameraException {
      return 'We couldn\'t take the photo. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final notifier = ref.read(identityProvider.notifier);
    final camera = ref.watch(cameraProvider(lens)).status;
    final canCapture = !busy && (camera == .ready || camera == .unavailable);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: WmSpacing.md,
              children: [
                PillSwitcher<DocumentType>(
                  segments: {
                    for (final type in DocumentType.values) type: type.label,
                  },
                  selected: ref.watch(identityProvider).documentType,
                  onChanged: notifier.selectDocument,
                ),
                CameraGate(
                  lens: lens,
                  builder: (preview) => CameraFrame.document(preview: preview),
                ),
                const Text(
                  'Fit the photo page inside the frame',
                  style: WmTypography.caption,
                  textAlign: TextAlign.center,
                ),
                const Wrap(
                  alignment: WrapAlignment.center,
                  spacing: WmSpacing.sm,
                  runSpacing: WmSpacing.sm,
                  children: [
                    StatusChip('No glare', withBorder: true, withIcon: false),
                    StatusChip(
                      'All corners visible',
                      withBorder: true,
                      withIcon: false,
                    ),
                    StatusChip('In focus', withBorder: true, withIcon: false),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WmSpacing.md),
        Row(
          mainAxisAlignment: .spaceEvenly,
          spacing: WmSpacing.md,
          children: [
            Flexible(
              child: WmPressable(
                onTap: busy ? null : () => run(notifier.uploadDocument),
                builder: (_) => Text(
                  'Upload a file',
                  textAlign: TextAlign.center,
                  style: WmTypography.button.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.textPrimary,
                  ),
                ),
              ),
            ),

            WmPressable(
              semanticLabel: 'Take photo',
              onTap: canCapture ? () => run(takePhoto) : null,
              builder: (_) => Stack(
                alignment: .center,
                children: [
                  AnimatedContainer(
                    duration: WmMotion.standard,
                    curve: WmMotion.curve,
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: colors.textPrimary, width: 3),
                      shape: .circle,
                    ),
                  ),
                  AnimatedContainer(
                    duration: WmMotion.standard,
                    curve: WmMotion.curve,
                    width: 57,
                    height: 57,
                    decoration: BoxDecoration(
                      color: canCapture ? colors.primary : colors.neutralBg,
                      shape: .circle,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Switch camera',
              icon: Icon(CupertinoIcons.camera_rotate),
              onPressed: camera == .ready && !busy
                  ? () => setState(() => lens = lens == .back ? .front : .back)
                  : null,
            ),
          ],
        ),

        SizedBox(height: WmSpacing.xl),
      ],
    );
  }
}
