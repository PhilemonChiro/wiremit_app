
enum WalletStatus {
  notAdded,
  added;

  static WalletStatus fromJson(String? value) {
    return switch (value) {
      'not_added' => WalletStatus.notAdded,
      'added' => WalletStatus.added,
      _ => WalletStatus.notAdded, // safe fallback
    };
  }
}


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