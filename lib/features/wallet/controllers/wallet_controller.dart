import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/wallet/models/wallet_model.dart';
import 'package:wiremit_app/main.dart';

class WalletNotifier extends Notifier<WalletModel> {
  Timer? _timer;

  @override
  WalletModel build() {
    ref.onDispose(() => _timer?.cancel());
    final card = ref.read(dataProvider).value?.card;
    if (card == null || !card.eligibleForWallet) {
      return const WalletModel(step: WalletStep.notEligible);
    }
    _startTimer();
    return const WalletModel();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      state = state.copyWith(resendIn: state.resendIn - 1);
      if (state.resendIn == 0) timer.cancel();
    });
  }

  /// A new code does not give the customer new attempts.
  void resend() {
    state = state.copyWith(resendIn: 60);
    _startTimer();
  }

  /// Mock provisioning: every code works except 000000.
  Future<void> verify(String code) async {
    if (state.verifying || state.step != WalletStep.confirm) return;
    state = state.copyWith(verifying: true);
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!ref.mounted) return;

    if (code == '000000') {
      final left = state.attemptsLeft - 1;
      state = state.copyWith(
        attemptsLeft: left,
        verifying: false,
        step: left == 0 ? WalletStep.tooManyAttempts : null,
      );
      return;
    }

    _timer?.cancel();
    state = state.copyWith(verifying: false, step: WalletStep.adding);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!ref.mounted) return;

    ref.read(appProvider.notifier).setState(walletStatus: .added);
    state = state.copyWith(step: WalletStep.added);
  }
}

// autoDispose: leaving the screen stops the timer and resets the flow.
final walletProvider =
    NotifierProvider.autoDispose<WalletNotifier, WalletModel>(
      WalletNotifier.new,
    );
