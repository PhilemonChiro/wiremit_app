import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wm_ui/wm_ui.dart';

class ErrorView extends ConsumerWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.wmColors;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(WmSpacing.screen),
        child: Column(
          spacing: WmSpacing.md,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_circle,
              size: 48,
              color: colors.error,
            ),
            Semantics(
              liveRegion: true,
              child: const Text(
                'We couldn\'t load your account',
                style: WmTypography.title,
                textAlign: TextAlign.center,
              ),
            ),
            Text(
              'Your money is safe. Check your connection and try again.',
              textAlign: TextAlign.center,
              style: WmTypography.body.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: WmSpacing.sm),
            WmButton(
              'Try again',
              onPressed: () => ref.invalidate(dataProvider),
            ),
          ],
        ),
      ),
    );
  }
}
