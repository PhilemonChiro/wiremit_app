import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/main.dart';
import 'package:wm_ui/wm_ui.dart';

/// Debug builds only: makes the dashboard fail, then goes home to show it.
class DebugFailSwitch extends ConsumerWidget {
  const DebugFailSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListRow(
      title: 'Debug: dashboard fails to load',
      trailing: Switch(
        value: DataRepository.fail,
        onChanged: (value) {
          DataRepository.fail = value;
          ref.invalidate(dataProvider);
          ref.read(appProvider.notifier).setState(mainNavPageIndex: 0);
        },
      ),
    );
  }
}
