import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wiremit_app/features/identity/models/liveness_model.dart';

/// Mock face checks: each pose passes after it is held for [hold].
class LivenessNotifier extends Notifier<LivenessModel> {
  static const tick = Duration(milliseconds: 100);
  static const getReady = Duration(seconds: 1);
  static const hold = Duration(seconds: 2);
  static const timeout = Duration(seconds: 10);

  /// Debug option: force the second check to fail or time out.
  static LivenessResult debugResult = LivenessResult.passed;

  Timer? _timer;
  Duration _elapsed = Duration.zero;

  @override
  LivenessModel build() {
    ref.onDispose(() => _timer?.cancel());
    return _start();
  }

  void retry() => state = _start();

  LivenessModel _start() {
    _timer?.cancel();
    _elapsed = Duration.zero;
    _timer = Timer.periodic(tick, (_) => _onTick());
    final checks = [...LivenessCheck.values]..shuffle();
    return LivenessModel(checks.take(4).toList());
  }

  void _onTick() {
    _elapsed += tick;
    final forced = state.done == 1 ? debugResult : LivenessResult.passed;
    final held = forced == .timedOut ? Duration.zero : _elapsed - getReady;
    final progress = (held.inMilliseconds / hold.inMilliseconds).clamp(
      0.0,
      1.0,
    );

    if (_elapsed >= timeout) return _finish(.timedOut);
    if (forced == .failed && progress >= 0.5) return _finish(.failed);
    if (progress < 1) {
      state = LivenessModel(state.checks, done: state.done, progress: progress);
      return;
    }

    _elapsed = Duration.zero;
    state = LivenessModel(state.checks, done: state.done + 1);
    if (state.done == state.checks.length) _finish(.passed);
  }

  void _finish(LivenessResult result) {
    _timer?.cancel();
    state = LivenessModel(
      state.checks,
      done: state.done,
      progress: result == .passed ? 1 : 0,
      result: result,
    );
    if (result != .passed) return;
    // Show the green ring for a moment before moving on.
    _timer = Timer(
      const Duration(milliseconds: 800),
      ref.read(identityProvider.notifier).livenessPassed,
    );
  }
}

final livenessProvider =
    NotifierProvider.autoDispose<LivenessNotifier, LivenessModel>(
      LivenessNotifier.new,
    );
