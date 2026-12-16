import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/wallet/views/wallet.dart';
import 'package:wiremit_app/main.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/features/card_details/controllers/card_details_controller.dart';

class CardDetails extends ConsumerStatefulWidget {
  const CardDetails({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CardDetailsState();
}

class _CardDetailsState extends ConsumerState<CardDetails> {
  @override
  Widget build(BuildContext context) {
    final dataprovider = ref.watch(dataProvider);
    final appprovider = ref.watch(appProvider);
    final colors = context.wmColors;
    final secondsLeft = ref.watch(revealProvider);
    final revealed = secondsLeft > 0;

    return Scaffold(
      appBar: AppBar(title: Text('Your card', style: WmTypography.title)),
      body: dataprovider.when(
        skipError: true,
        error: (_, _) => ErrorView(),
        loading: () => LoadingView(),
        data: (data) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              WmSpacing.screen,
              0,
              WmSpacing.screen,
              WmSpacing.xl + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              spacing: WmSpacing.lg,
              children: [
                PaymentCard(
                  lastFour: data.card.longLastFour(),
                  holderName: data.card.holderName,
                  expiry: data.card.expiry,
                  fullNumber: revealed ? data.card.formattedPan() : null,
                  cvv: revealed ? data.card.cvv : null,
                  frozen: appprovider.cardFrozen,
                ),
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    Expanded(
                      child: WmRoundedButton(
                        'Freeze',
                        icon: CupertinoIcons.slash_circle,
                        onPressed: () => ref
                            .read(appProvider.notifier)
                            .setState(cardFrozen: !appprovider.cardFrozen),
                      ),
                    ),
                    Expanded(
                      child: WmRoundedButton(
                        revealed ? 'Hide in ${secondsLeft}s' : 'Show details',
                        icon: revealed
                            ? CupertinoIcons.eye_slash
                            : CupertinoIcons.square_list,
                        onPressed: () => toggleDetails(ref, context),
                      ),
                    ),
                    Expanded(
                      child: WmRoundedButton(
                        'Limits',
                        icon: CupertinoIcons.arrow_up_arrow_down_square,
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(
                                content: Text('Card limits are coming soon'),
                              ),
                            ),
                      ),
                    ),
                  ],
                ),
                if (appprovider.walletStatus == .notAdded)
                  WalletButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => const Wallet(),
                        ),
                      );
                    },
                  )
                else
                  StatusChip(
                    'In $walletName',
                    status: .success,
                    icon: CupertinoIcons.checkmark_alt,
                  ),
                Column(
                  children: [
                    ListRow(
                      leading: Text(
                        'CARD',
                        style: WmTypography.heading.copyWith(
                          fontWeight: .w700,
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                    ListRow(
                      title: 'Status',
                      trailing: StatusChip(
                        appprovider.cardFrozen ? 'Inactive' : 'Active',
                        status: .neutral,
                        withIcon: false,
                      ),
                    ),
                    ListRow(
                      title: 'Contactless payments',
                      trailing: Switch(
                        value: appprovider.contactlessPayments,
                        onChanged: (state) => ref
                            .read(appProvider.notifier)
                            .setState(contactlessPayments: state),
                      ),
                    ),
                    ListRow(
                      title: 'Online payments',
                      trailing: Switch(
                        value: appprovider.onlinePayments,
                        onChanged: (state) => ref
                            .read(appProvider.notifier)
                            .setState(onlinePayments: state),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
