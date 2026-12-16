import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/card_details/views/card_details.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/identity/views/identity.dart';
import 'package:wiremit_app/main.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:wiremit_app/features/dashboard/controllers/balance_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/features/dashboard/views/activity_tile.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<Dashboard> {
  final greeting = "Good morning";
  Future<void> refresh() async {
    try {
      ref.invalidate(dataProvider);
      await ref.read(dataProvider.future);
    } on Exception {
      if (!mounted || DataRepository.fail) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('We couldn\'t refresh. Showing your last update.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final dataprovider = ref.watch(dataProvider);
    final appprovider = ref.watch(appProvider);
    final hideBalance = ref.watch(hideBalanceProvider);
    // Once loaded, a failed refresh keeps the data on screen.
    // The debug switch turns this off to show the loading and error states.
    final keepData = dataprovider.hasValue && !DataRepository.fail;

    return Scaffold(
      appBar: dataprovider.when(
        error: (_, _) => null,
        loading: () => null,
        skipLoadingOnRefresh: keepData,
        skipError: keepData,
        data: (data) {
          return AppBar(
            // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting, style: WmTypography.caption),
                Text(data.firstName),
              ],
            ),
            leading: Avatar('${data.firstName[0]}${data.lastName[0]}'),
            actions: [
              IconButton(
                tooltip: 'Notifications',
                icon: const Icon(CupertinoIcons.bell),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('You have no notifications')),
                ),
              ),
            ],
            leadingWidth: 40,
          );
        },
      ),
      body: dataprovider.when(
        error: (_, _) => ErrorView(),
        loading: () => LoadingView(),
        skipLoadingOnRefresh: keepData,
        skipError: keepData,
        data: (data) => RefreshIndicator(
          onRefresh: refresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              spacing: WmSpacing.md,
              children: [
                SizedBox(height: WmSpacing.sm),
                CardPattern(
                  child: Padding(
                    padding: const EdgeInsets.all(WmSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: WmSpacing.md,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Available balance',
                              style: WmTypography.caption.copyWith(
                                color: colors.onCardFace,
                              ),
                            ),
                            IconButton(
                              tooltip: hideBalance
                                  ? 'Show balance'
                                  : 'Hide balance',
                              icon: Icon(
                                hideBalance
                                    ? CupertinoIcons.eye
                                    : CupertinoIcons.eye_slash,
                              ),
                              color: colors.onCardFace,
                              padding: EdgeInsets.zero,
                              alignment: Alignment.centerRight,
                              onPressed: ref
                                  .read(hideBalanceProvider.notifier)
                                  .toggle,
                            ),
                          ],
                        ),
                        AmountDisplay(
                          '${data.currency} ${formatCents(data.balanceMinor)}',
                          hidden: hideBalance,
                          color: colors.onCardFace,
                        ),
                        Text(
                          'Updated just now',
                          style: WmTypography.caption.copyWith(
                            color: colors.onCardFace,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (appprovider.identityStatus == .notStarted)
                  WmBanner(
                    icon: CupertinoIcons.person_crop_circle_badge_checkmark,
                    message: 'Verify your identity to unlock your card',
                    actionLabel: 'Start',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => const Identity(),
                        ),
                      );
                    },
                  )
                else if (appprovider.identityStatus == .inReview)
                  const WmBanner(
                    icon: CupertinoIcons.clock,
                    message: 'Your identity is being reviewed',
                  )
                else
                  const WmBanner(
                    icon: CupertinoIcons.checkmark_seal,
                    message: 'Your identity is verified',
                  ),
                SectionHeader(
                  'Your card',
                  actionLabel: 'Manage',
                  onAction: () => ref
                      .read(appProvider.notifier)
                      .setState(mainNavPageIndex: 1),
                ),

                CardTile(
                  title: data.card.name,
                  subTitle: data.card.shortLastFour(),
                  leading: BlankCard(),
                  trailing: appprovider.walletStatus == .notAdded
                      ? StatusChip(
                          'Not in wallet',
                          status: WmStatus.neutral,
                          withBorder: true,
                          withIcon: false,
                        )
                      : StatusChip(
                          'In $walletName',
                          status: WmStatus.success,
                          icon: CupertinoIcons.checkmark_alt,
                        ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const CardDetails(),
                      ),
                    );
                  },
                ),
                SectionHeader(
                  'Recent activity',
                  actionLabel: 'See all',
                  onAction: () => ref
                      .read(appProvider.notifier)
                      .setState(mainNavPageIndex: 2),
                ),
                if (data.activity.isEmpty) const Text('No activity yet'),
                for (final item in data.activity.take(5)) ActivityTile(item),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
