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
          ],
        ),
      ),
    );
  }
}
