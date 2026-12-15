import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

final localAuthProvider = Provider((_) => LocalAuthentication());

class RevealNotifier extends Notifier<int> {
  static const seconds = 30; /// Seconds left before the card details hide again.
  Timer? _timer;

  @override
  int build() {
    // Inactive comes before the app switcher takes its snapshot.
    final lifecycle = AppLifecycleListener(onInactive: hide);
    ref.onDispose(() {
      lifecycle.dispose();
      _timer?.cancel();
    });
    return 0;
  }

  void hide() {
    _timer?.cancel();
    state = 0;
  }

  /// Returns a message to show, or null if it worked or was cancelled.
  Future<String?> reveal() async {
    try {
      final confirmed = await ref
          .read(localAuthProvider)
          .authenticate(localizedReason: 'Confirm it\'s you to see your card');
      if (!confirmed || !ref.mounted) return null;
    } on LocalAuthException catch (error) {
      return switch (error.code) {
        .userCanceled || .systemCanceled || .timeout || .authInProgress => null,
        .noCredentialsSet =>
          'Set a passcode on this phone to see your card details.',
        .temporaryLockout || .biometricLockout =>
          'Too many tries. Unlock your phone, then try again.',
        _ => 'We couldn\'t confirm it\'s you. Please try again.',
      };
    }

    state = seconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state > 1 ? state-- : hide();
    });
    return null;
  }
}

// autoDispose: leaving the screen hides the details.
final revealProvider = NotifierProvider.autoDispose<RevealNotifier, int>(
  RevealNotifier.new,
);

Future<void> toggleDetails(WidgetRef ref, BuildContext context) async {
  final reveal = ref.read(revealProvider.notifier);
  if (ref.read(revealProvider) > 0) return reveal.hide();
  final message = await reveal.reveal();
  if (message == null || !context.mounted) return;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));
}