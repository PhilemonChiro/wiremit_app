import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wiremit_app/features/identity/models/camera_model.dart';

class CameraNotifier extends Notifier<CameraModel> {
  CameraNotifier(this.lens);

  final CameraLensDirection lens;
  CameraController? _controller;
  bool _paused = false;

  @override
  CameraModel build() {
    // The camera must be released while the app is in the background.
    final lifecycle = AppLifecycleListener(
      onInactive: _pause,
      onResume: _resume,
    );
    ref.onDispose(() {
      lifecycle.dispose();
      _controller?.dispose();
    });
    _check();
    return const CameraModel(.loading);
  }

  void _pause() {
    if (_controller == null) return;
    _paused = true;
    _controller?.dispose();
    _controller = null;
    state = const CameraModel(.loading);
  }

  void _resume() {
    // Blocked: the customer may be coming back from the system settings.
    if (!_paused && state.status != .blocked) return;
    _paused = false;
    _check();
  }

  Future<void> _check() async {
    try {
      if ((await availableCameras()).isEmpty) return _set(.unavailable);
      if (await Permission.camera.isGranted) return await _open();
      if (ref.mounted && state.status != .blocked) _set(.explain);
    } on Exception {
      _set(.unavailable);
    }
  }

  /// Shows the system prompt, or the settings once it can't be shown again.
  Future<void> allow() async {
    if (state.status == .blocked) {
      await openAppSettings();
      return;
    }
    final permission = await Permission.camera.request();
    if (permission.isGranted) return await _open();
    _set(permission.isPermanentlyDenied ? .blocked : .denied);
  }

  Future<void> _open() async {
    CameraController? controller;
    try {
      final cameras = await availableCameras();
      controller = CameraController(
        cameras.firstWhere(
          (camera) => camera.lensDirection == lens,
          orElse: () => cameras.first,
        ),
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
    } on Exception {
      await controller?.dispose();
      return _set(.unavailable);
    }
    // The customer left, or the app went to the background, while opening.
    if (!ref.mounted || _paused) return controller.dispose();
    _controller = controller;
    state = CameraModel(.ready, controller);
  }

  void _set(CameraStatus status) {
    if (ref.mounted) state = CameraModel(status);
  }

  /// Null when there is no camera. Throws if taking the photo fails.
  Future<Uint8List?> capture() async {
    final controller = _controller;
    if (controller == null) return null;
    final file = File((await controller.takePicture()).path);
    final photo = await file.readAsBytes();
    await file.delete(); // the plugin's own copy is not encrypted
    return photo;
  }
}

final cameraProvider = NotifierProvider.autoDispose
    .family<CameraNotifier, CameraModel, CameraLensDirection>(
      CameraNotifier.new,
    );
