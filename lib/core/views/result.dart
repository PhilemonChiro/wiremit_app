import 'package:flutter/material.dart';
import 'package:wm_ui/wm_ui.dart';

/// Full-screen outcome of a flow: icon, title, message and one action.
class ResultView extends StatelessWidget {
  const ResultView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.onBack,
    this.success = false,
  });

  final IconData icon;
  final String title, message, actionLabel;
  final VoidCallback onAction;
  final VoidCallback? onBack;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                spacing: WmSpacing.md,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: success
                        ? colors.successBg
                        : colors.errorBg,
                    child: Icon(
                      icon,
                      size: 36,
                      color: success ? colors.success : colors.error,
                    ),
                  ),
                  const SizedBox(height: WmSpacing.sm),
                  Semantics(
                    liveRegion: true,
                    header: true,
                    child: Text(
                      title,
                      style: WmTypography.title,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: WmTypography.body.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Row(
          spacing: WmSpacing.sm,
          children: [
            if (!success)
              Expanded(
                child: WmButton(
                  'Back',
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                ),
              ),
            Expanded(child: WmButton(actionLabel, onPressed: onAction)),
          ],
        ),
      ],
    );
  }
}
