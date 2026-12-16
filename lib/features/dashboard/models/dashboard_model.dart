import 'package:wiremit_app/core/models/card_model.dart';
import 'package:wiremit_app/core/models/identity_model.dart';

enum ActivityType {
  transferSent,
  cardPayment,
  topUp,
  refund;

  static ActivityType fromJson(String? value) {
    return switch (value) {
      'transfer_sent' => ActivityType.transferSent,
      'card_payment' => ActivityType.cardPayment,
      'top_up' => ActivityType.topUp,
      'refund' => ActivityType.refund,
      _ => ActivityType.transferSent, // safe fallback
    };
  }
}

enum ActivityStatus { completed, pending, failed }

class Activity {
  const Activity(
    this.type,
    this.title,
    this.ammountMinor,
    this.currency,
    this.status,
    this.createdAt,
  );

  final ActivityType type;
  final String title, currency;
  final int ammountMinor;
  final ActivityStatus status;
  final DateTime createdAt;
}

class Dashboard {
  const Dashboard(
    this.firstName,
    this.lastName,
    this.mobileNumber,
    this.balanceMinor,
    this.currency,
    this.card,
    this.identityStatus,
    this.activity,
  );

  final String firstName, lastName, mobileNumber, currency;
  final int balanceMinor;
  final CardInfo card;
  final IdentityStatus identityStatus;
  final List<Activity> activity;
}

extension type DashboardDto(Map<String, dynamic> json) {
  Dashboard toModel() {
    final card = json['card'];
    return Dashboard(
      json['customer']['firstName'],
      json['customer']['lastName'],
      json['customer']['mobileNumber'],
      json['balance']['amountMinor'],
      json['balance']['currency'],
      CardInfo(
        card['name'],
        card['network'],
        card['holderName'],
        card['expiry'],
        card['pan'],
        card['cvv'],
        WalletStatus.fromJson(card['walletStatus']),
        card['eligibleForWallet'],
        card['frozen'],
        card['contactlessPayments'],
        card['onlinePayments'],
      ),
      IdentityStatus.fromJson(json['identity']['status']),
      [
        for (final a in json['activity'])
          Activity(
            ActivityType.fromJson(a['type']),
            a['title'],
            a['amountMinor'],
            a['currency'],
            ActivityStatus.values.byName(a['status']),
            DateTime.parse(a['createdAt']).toLocal(),
          ),
      ],
    );
  }
}
