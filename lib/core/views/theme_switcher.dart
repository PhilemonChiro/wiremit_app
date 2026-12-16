import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/controllers/theme_controller.dart';
import 'package:wm_ui/wm_ui.dart';

class ThemeSwitcher extends ConsumerWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: WmSpacing.sm,
      children: [
        const SectionHeader('Appearance'),
        PillSwitcher<ThemeMode>(
          segments: const {
            ThemeMode.system: 'System',
            ThemeMode.light: 'Light',
            ThemeMode.dark: 'Dark',
          },
          selected: ref.watch(themeProvider),
          onChanged: ref.read(themeProvider.notifier).select,
        ),
      ],
    );
  }
}
