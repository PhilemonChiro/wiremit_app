enum LivenessCheck {
  lookStraight('Look straight', 'Look straight at the camera'),
  blink('Blink', 'Blink slowly'),
  turnLeft('Turn left', 'Turn your head slowly to the left'),
  turnRight('Turn right', 'Turn your head slowly to the right'),
  smile('Smile', 'Give us a smile');

  const LivenessCheck(this.label, this.prompt);
  final String label, prompt;
}

enum LivenessResult { running, passed, failed, timedOut }

class LivenessModel {
  const LivenessModel(
    this.checks, {
    this.done = 0,
    this.progress = 0,
    this.result = LivenessResult.running,
  });

  final List<LivenessCheck> checks;

  /// How many checks have passed.
  final int done;

  /// How long the current pose has been held, 0 to 1.
  final double progress;
  final LivenessResult result;
}
