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

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<Dashboard> {
  final greeting = 'Good morning';
  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final dataprovider = ref.watch(dataProvider);
    final appprovider = ref.watch(appProvider);

    return Scaffold(
      appBar: dataprovider.when(
        error: (_, _) => null,
        loading: () => null,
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
                icon: Icon(CupertinoIcons.square_arrow_right),
                onPressed: () {},
              ),
            ],
            leadingWidth: 40,
          );
        },
      ),
      body: dataprovider.when(
        error: (_, _) => ErrorView(),
        loading: () => LoadingView(),
        data: (data) => SingleChildScrollView(
          child: Column(
            spacing: WmSpacing.md,
            children: [
              SizedBox(height: WmSpacing.sm),
              Container(
                decoration: BoxDecoration(
                  color: colors.neutralBg,
                  borderRadius: WmRadius.cardAll,
                ),
                width: double.infinity,
                padding: EdgeInsets.all(WmSpacing.lg),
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
                            color: colors.textSecondary,
                          ),
                        ),
                        Icon(CupertinoIcons.money_dollar),
                      ],
                    ),
                    AmountDisplay(
                      '${data.currency} ${formatCents(data.balanceMinor)}',
                    ),
                    Text(
                      'Updated just now',
                      style: WmTypography.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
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
              SectionHeader('Your card', actionLabel: 'Manage'),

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
                onAction: () {},
              ),
              for (final item in data.activity.take(5))
                Column(
                  mainAxisSize: .min,
                  spacing: WmSpacing.sm,
                  children: [
                    ListRow(
                      leading: Avatar(item.title[0]),
                      title: item.title,
                      subtitle: formatTime(item.createdAt),
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AmountDisplay(
                            '${item.currency} ${formatCents(item.ammountMinor)}',
                            size: AmountSize.small,
                          ),
                          SizedBox(height: WmSpacing.xs),
                          StatusChip(
                            item.status.name,
                            status: toWmStatus(item.status),
                          ),
                        ],
                      ),
                    ),
                    Container(height: .7, color: colors.neutralBg),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
