import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wm_ui/wm_ui.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

// Widget build(BuildContext context, WidgetRef ref) {
//   AsyncValue<Configuration> config = ref.watch(configProvider);

//   return config.when(
//     loading: () => const CircularProgressIndicator(),
//     error: (err, stack) => Text('Error: $err'),
//     data: (config) {
//       return Text(config.host);
//     },
//   );
// }

class _State extends ConsumerState<Dashboard> {
  final greeting = 'Good morning';
  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final dashboard_data = ref.watch(dashboardProvider);
    return Scaffold(
      appBar: dashboard_data.when(
        error: (_, _) => null,
        loading: () => null,
        data: (data) {
          return AppBar(
            // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting, style: WmTypography.caption),
                Text('${dashboard_data.value?.firstName}'),
              ],
            ),
            leading: Avatar(
              '${dashboard_data.value?.firstName[0]}${dashboard_data.value?.lastName[0]}',
            ),
            actions: [
              Icon(CupertinoIcons.square_arrow_right)
            ],
            leadingWidth: 40,
          );
        },
      ),
      body: dashboard_data.when(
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
                    Text(
                      'Available balance',
                      style: WmTypography.caption.copyWith(
                        color: colors.textSecondary,
                      ),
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
             WmBanner(
                icon: CupertinoIcons.person_crop_circle_badge_checkmark,
                message: 'Verify your identity to unlock your card',
                actionLabel: 'Start',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
