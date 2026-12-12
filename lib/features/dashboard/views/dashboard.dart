import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wm_ui/wm_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _HomeState();
}

class _HomeState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    final c = context.wmColors;
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .center,
              spacing: 10,
              children: [
                WmButton(
                  'Transfer',
                  onPressed: () {},
                ),
                StatusChip('Error', status: WmStatus.error),
                StatusChip('Neutral', status: WmStatus.neutral),
                StatusChip('Success', status: WmStatus.success),
                StatusChip('Warning', status: WmStatus.warning),
                AmountDisplay('20', hidden: true),
                ListRow(
                  leading: const Avatar('TM'),
                  title: 'Tariro M.',
                  subtitle: 'Today, 08:12',
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      AmountDisplay('USD 100.00', size: AmountSize.small),
                      SizedBox(height: WmSpacing.xs),
                      StatusChip('Pending', status: WmStatus.warning),
                    ],
                  ),
                ),
                Skeleton(
                  semanticLabel: 'Loading recent activity',
                  child: Padding(
                    padding: WmSpacing.screenInsets,
                    child: Row(
                      children: const [
                        SkeletonBox.circle(40),
                        SizedBox(width: WmSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SkeletonBox(width: 120, height: 14),
                              SizedBox(height: WmSpacing.xs),
                              SkeletonBox(width: 80, height: 12),
                            ],
                          ),
                        ),
                        SkeletonBox(width: 72, height: 14),
                      ],
                    ),
                  ),
                ),
                WmBanner(
                  icon: CupertinoIcons.person_crop_circle_badge_checkmark,
                  message: 'Verify your identity to unlock your card',
                  actionLabel: 'Start',
                  onTap: () {},
                ),
                const SizedBox(height: WmSpacing.xl),
                SectionHeader(
                  'Your card',
                  actionLabel: 'Manage',
                  onAction: () {},
                ),
                CardTile(
                  title: 'Wiremit Visa',
                  lastFour: '4417',
                  status: const StatusChip(
                    'In Apple Wallet',
                    status: WmStatus.success,
                  ),
                  onTap: () {},
                ),

                // Masked (default)
                const PaymentCard(
                  lastFour: '4417',
                  holderName: 'Rudo Moyo',
                  expiry: '08/29',
                ),

                // Revealed (only after biometrics; test values, never real card data)
                const PaymentCard(
                  lastFour: '4417',
                  holderName: 'Rudo Moyo',
                  expiry: '08/29',
                  fullNumber: '4000 1234 5678 4417',
                  cvv: '123',
                ),

                // Frozen
                const PaymentCard(
                  lastFour: '4417',
                  holderName: 'Rudo Moyo',
                  expiry: '08/29',
                  frozen: true,
                ),
                Image.asset(
                  'assets/brand/Wiremit-logo.png',
                 // package: 'wm_ui',
                  height: 80,
                  color:
                      c.cardFace, // tints the one-colour wordmark to onCardFace
                  semanticLabel: 'Wiremit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
