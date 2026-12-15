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

class CardInfo {
  const CardInfo(
    this.name,
    this.network,
    this.holderName,
    this.expiry,
    this.pan,
    this.cvv,
    this.walletStatus,
    this.eligibleForWallet,
    this.frozen,
    this.contactlessPayments,
    this.onlinePayments,
  );

  final String name, network, holderName, expiry, pan, cvv;
  final WalletStatus walletStatus;
  final bool eligibleForWallet, frozen, contactlessPayments, onlinePayments;

  String shortLastFour() => '•••• ${pan.substring(pan.length - 4, pan.length)}';
  String longLastFour() =>
      '•••• •••• •••• ${pan.substring(pan.length - 4, pan.length)}';

      /// Only for the revealed card, after the customer confirms it's them.
String formattedPan() =>
    pan.replaceAllMapped(RegExp(r'.{4}'), (m) => '${m[0]} ').trim();
}


