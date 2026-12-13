import 'identity_model.dart';

enum WalletStatus {notAdded,  added}

class CardInfo{
  const CardInfo(
    this.name,
    this.network,
    this.holderName,
    this.lastFour,
    this.expiry,
    this.pan,
    this.cvv,
    this.walletStatus,
    this.eligibleForWallet
  );

  final String name, network, holderName, lastFour, expiry, pan, cvv;
  final WalletStatus walletStatus;
  final bool eligibleForWallet;

  @override
  String toString() => 'CardInfo(•••• $lastFour)';

}