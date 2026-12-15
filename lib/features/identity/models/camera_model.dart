import 'package:camera/camera.dart';

enum CameraStatus {
  loading,

  /// Permission not asked yet: explain first.
  explain,
  denied,

  /// Permanently denied: only the system settings can change it.
  blocked,

  /// No camera, for example on a simulator: use the placeholder.
  unavailable,
  ready,
}

class CameraModel {
  const CameraModel(this.status, [this.controller]);

  final CameraStatus status;
  final CameraController? controller;
}
