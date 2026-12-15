enum WalletStep { confirm, adding, added, tooManyAttempts, notEligible }

class WalletModel {
  const WalletModel({
    this.step = WalletStep.confirm,
    this.attemptsLeft = 3,
    this.resendIn = 60,
    this.verifying = false,
  });

  final WalletStep step;
  final int attemptsLeft, resendIn;
  final bool verifying;

  WalletModel copyWith({
    WalletStep? step,
    int? attemptsLeft,
    int? resendIn,
    bool? verifying,
  }) => WalletModel(
    step: step ?? this.step,
    attemptsLeft: attemptsLeft ?? this.attemptsLeft,
    resendIn: resendIn ?? this.resendIn,
    verifying: verifying ?? this.verifying,
  );
}
