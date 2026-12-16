import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/views/activity_tile.dart';
import 'package:wm_ui/wm_ui.dart';

class ActivityView extends ConsumerWidget {
  const ActivityView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity', style: WmTypography.title)),
      body: ref
          .watch(dataProvider)
          .when(
            skipError: true,
            error: (_, _) => const ErrorView(),
            loading: () => const Padding(
              padding: WmSpacing.screenInsets,
              child: LoadingView(),
            ),
            data: (data) => data.activity.isEmpty
                ? const Center(child: Text('No activity yet'))
                // Builds only the rows on screen, so 1,000 items stay smooth.
                : ListView.builder(
                    key: const PageStorageKey('activity'),
                    padding: WmSpacing.screenInsets,
                    itemCount: data.activity.length,
                    itemBuilder: (_, i) => ActivityTile(data.activity[i]),
                  ),
          ),
    );
  }
}
