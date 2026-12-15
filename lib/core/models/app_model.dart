import 'package:wiremit_app/core/models/card_model.dart';
import 'package:wiremit_app/core/models/identity_model.dart';

class AppModel {
  const AppModel(
    this.walletStatus,
    this.identityStatus,
    this.mainNavPageIndex,
    this.cardFrozen,
    this.contactlessPayments,
    this.onlinePayments,
  );

  final WalletStatus walletStatus;
  final IdentityStatus identityStatus;
  final int mainNavPageIndex;
  final bool cardFrozen, contactlessPayments, onlinePayments;
}
