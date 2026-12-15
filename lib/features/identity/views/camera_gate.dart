import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/camera_controller.dart';
import 'package:wm_ui/wm_ui.dart';

/// Asks for the camera just in time.
/// The preview is null when there is no camera, so a placeholder shows.
class CameraGate extends ConsumerWidget {
  const CameraGate({super.key, required this.lens, required this.builder});

  final CameraLensDirection lens;
  final Widget Function(Widget? preview) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final camera = ref.watch(cameraProvider(lens));
    final (message, action) = switch (camera.status) {
      .ready || .unavailable || .loading => (null, null),
      .explain => (
        'We use your camera to photograph your document and for a short selfie check. Your photos are encrypted and only used to verify you.',
        'Continue',
      ),
      .denied => (
        'We can\'t verify you without the camera. You can allow it and carry on.',
        'Try again',
      ),
      .blocked => (
        'Camera access is off for Wiremit. Turn it on in Settings, then come back here.',
        'Open settings',
      ),
    };

    if (camera.status == .loading) {
      return const Center(child: CupertinoActivityIndicator());
    }
    if (message == null) {
      final controller = camera.controller;
      return builder(controller == null ? null : _Preview(controller));
    }
    return Center(
      child: Column(
        mainAxisSize: .min,
        spacing: WmSpacing.md,
        children: [
          Icon(
            CupertinoIcons.camera,
            size: 36,
            color: context.wmColors.textSecondary,
          ),
          const Text('Camera access', style: WmTypography.heading),
          Text(
            message,
            style: WmTypography.caption,
            textAlign: TextAlign.center,
          ),
          WmButton(
            action!,
            onPressed: ref.read(cameraProvider(lens).notifier).allow,
          ),
        ],
      ),
    );
  }
}

/// Fills the frame without stretching the picture.
class _Preview extends StatelessWidget {
  const _Preview(this.controller);

  final CameraController controller;

  @override
  Widget build(BuildContext context) {
    // The sensor reports its size in landscape.
    final size = controller.value.previewSize!;
    return FittedBox(
      fit: BoxFit.cover,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: size.height,
        height: size.width,
        child: CameraPreview(controller),
      ),
    );
  }
}
