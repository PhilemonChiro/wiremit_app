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
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Dashboard'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            WmButton(
              'Press Me',
              onPressed: () {
                print('hello');
              }, //loading: true,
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
            SectionHeader('Your card', actionLabel: 'Manage', onAction: () {}),
          CardTile(
  title: 'Wiremit Visa',
  lastFour: '4417',
  status: const StatusChip('In Apple Wallet', status: WmStatus.success),
  onTap: (){},
),



          ],
        ),
      ),
    );
  }
}
